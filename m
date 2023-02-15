Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pSEVi-0008Mr-Vf
	for mharc-grub-devel@gnu.org; Wed, 15 Feb 2023 04:55:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pSEVb-00086N-Ti
 for grub-devel@gnu.org; Wed, 15 Feb 2023 04:55:28 -0500
Received: from mout.gmx.net ([212.227.15.19])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pSEVZ-0004KV-VS
 for grub-devel@gnu.org; Wed, 15 Feb 2023 04:55:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1676454922; bh=X2voFMK+cEl/zU98FFhFpMCTMiIyKZNjLxQF5k/t7PY=;
 h=X-UI-Sender-Class:Date:From:To:Subject:References:In-Reply-To;
 b=N52nlswaPiAfBlSsW8bx/rMVKHGqVoaJJlb1Kx9Q5tlr8GRXhifd2Vu5B1ivjK/19
 IOsjACayV4rTh4fW+CxFddNcBwU24BPpHIW2focalMnkY/KX3gz7U8zUYHLh7Pmzbw
 cgmKM5BmMYLxJHeaIgrYsWa/NJEGH4eytzG3P18ZcoQt+4ZUN/yPZoZFJrLHtGq3h2
 zyxmJBNcacaPZ0h7QH0ro+UiFLLkmPQbNs9HMOsnHkBECYEfTdfNt3NqL17XYbTDPZ
 yyjUxMsPHYp2tgTvX7l1uoQDLW7oJeaqXcyHu6e7XiIt2I/J+0XYTGfEzH5EjW5byX
 tzIHVVWFQ4plA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.243.254]) by mail.gmx.net
 (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1M8hZD-1pWvTX0osr-004kID for <grub-devel@gnu.org>; Wed, 15 Feb 2023 10:55:22
 +0100
Date: Wed, 15 Feb 2023 10:55:44 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: Re: make check: grub-mkrescue fails missing unicode.pf2. Leftovers in
 /tmp
Content-Type: text/plain; charset="utf-8"
References: <20883390706746626444@scdbackup.webframe.org>
In-Reply-To: <20883390706746626444@scdbackup.webframe.org>
Message-Id: <24000390694684911059@scdbackup.webframe.org>
X-Provags-ID: V03:K1:1HyMwCdJRRuhQsNCFN9CY1PBIaZ32m//V1x7j6Q+ekcQLx8lNEg
 85FYA4+gvdoHdWE/iyoU9BcYIQswolBS/RasI/n+lPNNuUVX2NGxcqJekom5+wBLKfySi0K
 AJ3vj+xTTMh4IUwFd63iMZteuB5GAcnBZOkCwBkCta3XOi9W8DFq6NXZOMSbj/T56NawWmm
 +jrh3gBLY4PCMhMRtPxkA==
UI-OutboundReport: notjunk:1;M01:P0:oev2HXSoDTM=;9OPMmRs5O7futwXVwu+kl3kRK+m
 Dbl3xrxS2CAzMhLaOpQAlCWUVnGc2oX1Gu8ZPEuuNcWzS4qAoblrX2lDALAHtWMptiJTWSVz3
 EQWo51UWb2RJhW/69Ge0X+J0gC+EOe/CijuttH4yanNRN1gOw1lUhqgWt9Fgo4A9EZhv+tTAY
 FWSGEI/gJYjyV6j064y6p3VFSoUPMxtSqQX8vdZ82asz+5+hhHv7125D5uqyTxdGP2k1skYIq
 A7EwSANGKdfcVh6Cq+a3qk2SB7+1w/ZnCGGxG+lUe4eNvMAjcPgQnN1I7B5lM/2vdmG+fNBlM
 Ck0/cQlBsDgxqKdGDokUqQengOexBAcL0R1gbZZkb7Z3mxbgaUiYv5Tbg6NlBQrbxGzaiXIaZ
 Ihywq5cS5L3xFpoN1jitG6YgSkQd4RvShEp94HlaiKFkQsP+zMNOB0eUhebZh+0ZWvW3E0FSI
 I9aL8nuqDt6B0Ps+CRjOdCPMP153yMtvBk1flbKK43vYEVjOoKSBVnDwCfFxWE1ha5y+9IJSc
 ocOGEmo44W6QnrzrqZS8rLH6TN4emP/IDfWfmee7vmKb8HpusuFMs8WJ4zlHzy9xstK+rpa18
 s75etZK7MKr5onVAg1L95b/2vY6Tn+vK29PhPSKQotOOCHfnbpuKaooHHjVjuphL/ZGc3KYTm
 EHrdJJjl49mT/uuKAR+v4/KiZVyV7htXkntKQNunX3ybqFERvfLpy2d20yBzHlcnKnE+x4z/1
 5mt3vajPiJA4TwYw3amAniaYV+ykKd0iZ2/ra8sgFs95llPL5eSagx8HFg7JRuSyVvtViiXLS
 SNKrc4j/bK9krTogGngBjwoDbAz96uyroCUdfopxWM+EYqnLu9fi4PAdCzTAnMAC6IAa/EbxP
 FiyG85XfFHCbVERvg9pjUesiUFcFAFCN1+rUet9qSXopkaSjIn0lFttPIPu8gMX6eTbv5QtJ2
 pYRNgfC09m+l167CPJ7WgpoXC2I=
Received-SPF: pass client-ip=212.227.15.19; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Feb 2023 09:55:29 -0000

Hi,

another confused statement of mine:
> Unicode is mentioned two times in INSTALL.

I meant "Unifont" and "unifont".


Have a nice day :)

Thomas


