# SMBSM-FDD

**Sylvester Matrix-Based Similarity Method for Fabric Defect Detection**

MATLAB code for the paper:

> R. M. L. N. Kumari, G. A. C. T. Bandara, and M. B. Dissanayake, "Sylvester Matrix-Based Similarity Estimation Method for Automation of Defect Detection in Textile Fabrics," *Journal of Sensors*, vol. 2021, Article ID 6625421, 11 pages, 2021. [https://doi.org/10.1155/2021/6625421](https://doi.org/10.1155/2021/6625421)

## Overview

Fabric defect detection is a key quality-control step in textile manufacturing. This work proposes a referential machine-vision method: a test image of the fabric is compared against a defect-free reference image to locate faults automatically.

The pipeline described in the paper has six stages:

1. **Resolution matching**: reference and test images are brought to the same size.
2. **Image enhancement**: Histogram Specification (HS) matches the test image's contrast to the reference image. Median–Mean-Based Sub-Image-Clipped Histogram Equalization (MMSICHE) then improves contrast while preserving brightness and entropy.
3. **Image registration**: an affine geometric transformation aligns the test image with the reference image.
4. **Image subtraction**: an absolute difference followed by a double threshold and hysteresis decides whether defects are present.
5. **Edge detection**: Sparse Banded Filter Matrices (SBFM) implement a zero-phase high-pass Butterworth filter.
6. **Fault detection**: the rank of the Sylvester matrix built from the characteristic polynomials of matching sub-windows measures how dissimilar they are.

Reported results: **93.4% accuracy**, **95.8% precision**, **100% recall**, about **2275 ms** per image.

## Repository contents

| File | Description |
|---|---|
| `MainCode.m` | Main script. Loads a reference/test image pair, runs HS and MMSICHE enhancement, then a two-level Haar wavelet decomposition. Compares window-wise statistics (mean, energy, standard deviation, entropy) of the combined detail sub-bands, applies hysteresis and displays the detected faults. |
| `HS_FUNCTION.m` | Histogram Specification of the reference and test images. |
| `MMSICHE_FUNCTION.m` | Median–Mean-Based Sub-Image-Clipped Histogram Equalization. |
| `LL_H_V_DandNoLL_HD_VD.m` | Window-wise statistics of the wavelet sub-bands for the reference and test images. |
| `overallCal.m` | Whole-image statistics (mean, energy, standard deviation, entropy) of the reference wavelet sub-bands. |
| `hysteresis3d.m` | Double-threshold hysteresis on a fault map. |
| `exact_histogram.m`, `pixel_order.m` | Exact histogram specification, used by `HS_FUNCTION.m`. Third-party code by Anton Semechko. |
| `p2_r.jpg`, `p2_t.jpg` | Sample pair 2: reference (`_r`) and test (`_t`) images. |
| `p6_r.jpg`, `p6_t.jpg` | Sample pair 6: reference (`_r`) and test (`_t`) images. |

## Requirements

- MATLAB (R2016b or newer recommended)
- Image Processing Toolbox
- Wavelet Toolbox

## Usage

1. Clone the repository and open the folder in MATLAB:

   ```bash
   git clone https://github.com/chanakatb/SMBSM-FDD.git
   cd SMBSM-FDD
   ```

2. Run the main script:

   ```matlab
   MainCode
   ```

3. To try another image pair, change these two lines in `MainCode.m`:

   ```matlab
   x_r_Original = imread('p6_r.jpg');   % reference image
   x_t_Original = imread('p6_t.jpg');   % test image
   ```

### Parameters (in `MainCode.m`)

| Parameter | Default | Meaning |
|---|---|---|
| `w` | `6` | Sub-window size in pixels |
| `am_difHD`, `am_difVD` | `20` | Acceptable mean error (%) |
| `ae_difHD`, `ae_difVD` | `15` | Acceptable energy error (%) |
| `asd_difHD`, `asd_difVD` | `10` | Acceptable standard deviation error (%) |
| `aq_difHD`, `aq_difVD` | `5` | Acceptable entropy error (%) |

The script opens figures for the enhancement results, the wavelet decompositions and the final fault map. It also prints the run time.

## Dataset

The paper evaluates the method on the **KTH-TIPS** and **KTH-TIPS2** texture databases:
[https://www.csc.kth.se/cvap/databases/kth-tips/download.html](https://www.csc.kth.se/cvap/databases/kth-tips/download.html)

## Citation

If you use this code, please cite:

```bibtex
@article{kumari2021sylvester,
  title={Sylvester Matrix-Based Similarity Estimation Method for Automation of Defect Detection in Textile Fabrics},
  author={Kumari, RMLN and Bandara, GACT and Dissanayake, Maheshi B},
  journal={Journal of Sensors},
  volume={2021},
  number={1},
  pages={6625421},
  year={2021},
  publisher={Wiley Online Library}
}
```

## Acknowledgements

`exact_histogram.m` and `pixel_order.m` were written by Anton Semechko. They implement exact histogram specification as described by Coltuc, Bolon and Chassery (*IEEE Transactions on Image Processing*, 15(5), 2006).
