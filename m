Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l6Vmz-0005Ky-Ug
	for mharc-grub-devel@gnu.org; Mon, 01 Feb 2021 04:46:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53528)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1l6Vmu-0005KM-CW
 for grub-devel@gnu.org; Mon, 01 Feb 2021 04:46:28 -0500
Received: from mout.gmx.net ([212.227.15.18]:46023)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1l6Vmr-0003xm-JL
 for grub-devel@gnu.org; Mon, 01 Feb 2021 04:46:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1612172780;
 bh=JS/y+FKhn67VVZsyRfZ5wX82xSPo6mWtpJ2/dSXAJ1Q=;
 h=X-UI-Sender-Class:Subject:To:References:From:Date:In-Reply-To;
 b=bROgcr4d6c7QoIKJfnFSrZ1uSXTJ6hmlFq2DcgFBTkAfroaHesif2bLYJlg1bkagD
 JbuZWjvqlCgmKMnI7r0TyRqVBOzRlHiQRPLIljMq+uIhKafxmd/fdn9QShO0yQrjN+
 OsmTQTIl4xALj/QJ31KeX9jsXw/0HhfEOh/wYA/E=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [172.30.9.7] ([131.228.32.167]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MiaY9-1lZGEV2pOB-00fjBq for
 <grub-devel@gnu.org>; Mon, 01 Feb 2021 10:46:20 +0100
Subject: Re: [RFC] efi spi flash support - where to place
To: grub-devel@gnu.org
References: <2d4eb2cf-bdef-930e-f87a-689c16127390@gmx.de>
 <280c9985-2be9-df27-c58c-e1d32fe82f0e@molgen.mpg.de>
 <041f9948-dfeb-459a-deb6-f0fcc27d4811@gmx.de>
 <cab0e912-e919-094a-8aef-7fa5222589ef@molgen.mpg.de>
From: Michael Lawnick <ml.lawnick@gmx.de>
Message-ID: <752d756d-d785-0f7c-df2e-10354d23faa6@gmx.de>
Date: Mon, 1 Feb 2021 10:46:19 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.0
MIME-Version: 1.0
In-Reply-To: <cab0e912-e919-094a-8aef-7fa5222589ef@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:OafLWwsNsSzV/56xPZbtDiJYpsFFXN4tX9O0oRVlCP/mOj9H/Gj
 BN3DZhc7C16r+CFJWeaoF6FDW9KhCkFQOzkcIJGy03DqZwKvATRaeuFznxmYlpHTP3zvbNN
 NasmjI7YSiDs32qktWn+wV36WYXS1XGiIN/M+0iZJnpIpBV2SXh2gD7QvnASJoq6y4mWOWa
 N3oCs2PqAEkTPEbhHedAA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:mWk44x7kjZ0=:WiIgxbkMYXVf06c0IC4uHY
 LBJuaXNCcDNQWA69fX9TRBWUqCkHny/ynmsnvhMi3HrZFcu4H177rf9hYYcrHEblYMf4rwFGX
 oaUObxmmvMKgWtRZ6bJLTnSuanXAUnWiEtyVkxiPsAmKSUIKzIcL5RhLmHjDAeqyLLhLv/ZQK
 EKceYs7bNx1XTU8XqIeE4xZQHqJKxe0kFx9JE1cN32RZ9l5b8iH+vVyBEif1qMvFLr0FIjPAh
 UbGr1YmROzGbjEjh1B3M6H+dMgHgE+pLNrJhUqLjSihOq5wltQBzXkvF54z902aQjz7TjW//c
 ml/GHSSpotwowTztTKKtYGviRWsMgwVTE9OfKPJU1bNuxeYcci58r6NFiSINBY9qhtvAF0Q+T
 VL/VLnbNJPw4t8dGCU75zke3ttLU6m9ocarcOFjOwWCZ7Yzeqtq73ZN8EIth1EghiERjy6rEj
 AV5nOiuSIsgS8otSoveNimxWeDVYUQprci50lZC6HkE4yu3eQKIDuyJQhEckkZsjL1/KiOsWM
 ZksPBmPLvJbCiRS1obiGDgWb1GejOjPJPeZtQQedc8tADppQ+oBOXyroVJMAyFeqLPvM7UMa8
 H1GJwm5mdF3kT6oYED1mrEEKh1qhk5lDlBNl3e6/IHNd4gvX1YrnY5VgKL5SFRQspcDXj+wN4
 eXBRsIQYGM6jkEGWEYLCehXyi4XvaQbt0RBWlAjh+CcxA7b7JnzBXScoz7Cs/jmKEpDsg7q/I
 AubHNex/chEcQwoT1lmZNfmzLKktFfmf6aWn7+MyeRvSUgd6mTm5TBVMKMQePfp4onM9hM9fn
 ML0cYmV6F+jQMIACwmja4C32+VkdIppU8kUJOuFzVbm+LZONzFqWVNwlSBTC9P0aXnZnvLW6P
 w/QUDbWXOG5yxbkDDWLw==
Received-SPF: pass client-ip=212.227.15.18; envelope-from=ml.lawnick@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.079,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 01 Feb 2021 09:46:28 -0000

Am 22.01.2021 um 16:58 schrieb Paul Menzel:
>> I'm not (yet) in sync with grub timeline, when is next release planned
>> (last commit date)?
>
> March *last* year sometime? ;-) I think the current date is March,
> though re-reading the list posts, do not hold your breath, that it will
> be committed, as the maintainers won=E2=80=99t have time to apply the co=
mmit.

:-)

My commitr is currently in approval process for upstream by company.
Hope to get a 'go' next week.

In parallel I am now working on EFI_PCI_IO_CONTROL and run into a
problem while trying to find a common API:
 From U-Boot I am accustomed to #define CONFIG_xxxxx usage. This
approach seems not to be used in GRUB but just module selection.

How can I control compilation of component selection dependent code
parts, especially in header files?
e.g. something like this (noted just for demo)
#ifdef EFI_PCI
typedef struct pci_dev {
EFI_type *attr1;
EFI_type *attr2;
};
#else
typedef struct pci_dev {
grub_type *attr3;
grub_type *attr4;
};
#endif

=2D-
KR
Michael

