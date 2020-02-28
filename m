Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j7erb-0003ZQ-FY
	for mharc-grub-devel@gnu.org; Fri, 28 Feb 2020 07:35:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47979)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1j7erY-0003Ym-HX
 for grub-devel@gnu.org; Fri, 28 Feb 2020 07:35:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1j7erX-00058t-Ar
 for grub-devel@gnu.org; Fri, 28 Feb 2020 07:35:28 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:53636)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1j7erV-00058R-Tw
 for grub-devel@gnu.org; Fri, 28 Feb 2020 07:35:26 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 01SCXxSN177248;
 Fri, 28 Feb 2020 12:35:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=ffySdQJGd9wtxP4P6uTllJmkV5WyQv5bjfZECNi2Wjc=;
 b=HJBOuiExYGn9PzEdVdwEoxMAVx4erHnSrOcejj6qVyKZDlHEYwXRIGPWyT8vVwSMXGWF
 3SdfKSgkUgAXFDN1zCu8mSEOR3vWsp2KA8pbty0dciHiaGZJsFOWvFEZRCPEHe7afdiW
 rHk3XkmyQ34Ngt405bY/acburgz2Uh9RLD51i2hWMsJeEURH23/mDNrbpxIENw0Nm+1a
 3V5cco41NIGJ1ye/Li5nbxKVhZ0+5ipf3oDF0pJUCeUpf5pCGHsaY25p8FtvizhLDtw3
 1RT63lLFdoZUX6ALW1XtqVEyZntynRB8JY70dfs1h8IHFj4mSaLDFpv8RmFEhfHmh6vr bQ== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2130.oracle.com with ESMTP id 2ydcsntn0q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 28 Feb 2020 12:35:24 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 01SCWfqD110313;
 Fri, 28 Feb 2020 12:35:24 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
 by userp3020.oracle.com with ESMTP id 2ydj4qnfqe-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 28 Feb 2020 12:35:24 +0000
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
 by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id 01SCZNG6012852;
 Fri, 28 Feb 2020 12:35:23 GMT
Received: from tomti.i.net-space.pl (/10.175.193.240)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 28 Feb 2020 04:35:23 -0800
Date: Fri, 28 Feb 2020 13:35:19 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH 09/10] video: Add more debug output on GOP and UGA probing
Message-ID: <20200228123519.kqvfd5adbdnr66p7@tomti.i.net-space.pl>
References: <20200225122553.1120216-1-javierm@redhat.com>
 <20200225122553.1120216-10-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200225122553.1120216-10-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9544
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 phishscore=0 suspectscore=2
 spamscore=0 adultscore=0 malwarescore=0 mlxlogscore=999 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2001150001
 definitions=main-2002280103
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9544
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 malwarescore=0 bulkscore=0
 lowpriorityscore=0 mlxlogscore=999 phishscore=0 spamscore=0 adultscore=0
 suspectscore=2 impostorscore=0 clxscore=1015 priorityscore=1501
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2001150001
 definitions=main-2002280103
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Fri, 28 Feb 2020 12:35:29 -0000

On Tue, Feb 25, 2020 at 01:25:52PM +0100, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
> 
> Add debug information to EFI GOP and UGA video drivers probing function.

Same as for patch #8...

Daniel

> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
> 
>  grub-core/video/efi_gop.c | 8 +++++++-
>  grub-core/video/efi_uga.c | 4 ++--
>  2 files changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/grub-core/video/efi_gop.c b/grub-core/video/efi_gop.c
> index c9e40e8d4e9..be446f8d291 100644
> --- a/grub-core/video/efi_gop.c
> +++ b/grub-core/video/efi_gop.c
> @@ -71,7 +71,10 @@ check_protocol (void)
>    handles = grub_efi_locate_handle (GRUB_EFI_BY_PROTOCOL,
>  				    &graphics_output_guid, NULL, &num_handles);
>    if (!handles || num_handles == 0)
> -    return 0;
> +    {
> +      grub_dprintf ("video", "GOP: no handles\n");
> +      return 0;
> +    }
>  
>    for (i = 0; i < num_handles; i++)
>      {
> @@ -81,6 +84,7 @@ check_protocol (void)
>        grub_video_gop_iterate (check_protocol_hook, &have_usable_mode);
>        if (have_usable_mode)
>  	{
> +	  grub_dprintf ("video", "GOP: found usable mode\n");
>  	  grub_free (handles);
>  	  return 1;
>  	}
> @@ -89,6 +93,8 @@ check_protocol (void)
>    gop = 0;
>    gop_handle = 0;
>  
> +  grub_dprintf ("video", "GOP: no usable mode\n");
> +
>    return 0;
>  }
>  
> diff --git a/grub-core/video/efi_uga.c b/grub-core/video/efi_uga.c
> index 97a607c01a5..e74d6c23500 100644
> --- a/grub-core/video/efi_uga.c
> +++ b/grub-core/video/efi_uga.c
> @@ -110,7 +110,7 @@ find_card (grub_pci_device_t dev, grub_pci_id_t pciid, void *data)
>      {
>        int i;
>  
> -      grub_dprintf ("fb", "Display controller: %d:%d.%d\nDevice id: %x\n",
> +      grub_dprintf ("video", "Display controller: %d:%d.%d\nDevice id: %x\n",
>  		    grub_pci_get_bus (dev), grub_pci_get_device (dev),
>  		    grub_pci_get_function (dev), pciid);
>        addr += 8;
> @@ -140,7 +140,7 @@ find_card (grub_pci_device_t dev, grub_pci_id_t pciid, void *data)
>  	  base64 <<= 32;
>  	  base64 |= (old_bar1 & GRUB_PCI_ADDR_MEM_MASK);
>  
> -	  grub_dprintf ("fb", "%s(%d): 0x%" PRIxGRUB_UINT64_T "\n",
> +	  grub_dprintf ("video", "%s(%d): 0x%" PRIxGRUB_UINT64_T "\n",
>  			((old_bar1 & GRUB_PCI_ADDR_MEM_PREFETCH) ?
>  			"VMEM" : "MMIO"), type == GRUB_PCI_ADDR_MEM_TYPE_64 ? i - 1 : i,
>  			base64);
> -- 
> 2.24.1
> 

