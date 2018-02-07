Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ejOKp-0001mt-UJ
	for mharc-grub-devel@gnu.org; Wed, 07 Feb 2018 06:56:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47738)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ejOKn-0001km-Mz
	for grub-devel@gnu.org; Wed, 07 Feb 2018 06:56:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ejOKk-0004lm-Jn
	for grub-devel@gnu.org; Wed, 07 Feb 2018 06:56:17 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:44200)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1ejOKk-0004kZ-D3
	for grub-devel@gnu.org; Wed, 07 Feb 2018 06:56:14 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w17Bu5eG041070; Wed, 7 Feb 2018 11:56:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=NKHye3u7DexSfdON+n8r9RqGXIrmDtun8t7jJZB9Nes=;
	b=QjAfSswObNVuVm9zsILTOSrwQc5ZX+m12CPBoD9Db6/+KBlrp5FkPwdgFVrQvMxIjiFN
	dCTAwpTN4JdaFBuVUwFvm34Xf5HwMIf0SJxr7FfrP1FUJZD+mWsUs5YanUWI/CKgkwOG
	7yKqXNVNEJuaVO8sY+RwIe4/BFPu00T8J2/VtuBP2QG1Lm2LMVMhCSKY7iI+V6TVvWci
	glkUhjf6fIci2kOZli/oV6tnCHU94pvk5Q0A/nxF5VhitreXU66OBYjdLTxFmRaWDoBT
	NGh38NIsgaFNQy6lK+AVJnI4/M/Mwn985NsgFowB4m9B71Yq0OGmRXEMVamSqPQ/mJRk
	CA== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2120.oracle.com with ESMTP id 2g009c06km-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 07 Feb 2018 11:56:06 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w17BrKMW026126
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Wed, 7 Feb 2018 11:53:20 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w17BrIAj023587;
	Wed, 7 Feb 2018 11:53:18 GMT
Received: from olila.local.net-space.pl (/10.175.179.120)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 07 Feb 2018 03:53:16 -0800
Date: Wed, 7 Feb 2018 12:53:13 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org, glaubitz@physik.fu-berlin.de
Subject: Re: [PATCH V2] sparc64: fix OF path names for sun4v systems
Message-ID: <20180207115313.GB31868@olila.local.net-space.pl>
References: <1517374188-175569-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1517374188-175569-1-git-send-email-eric.snowberg@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8797
	signatures=668663
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802070150
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 07 Feb 2018 11:56:19 -0000

On Tue, Jan 30, 2018 at 08:49:48PM -0800, Eric Snowberg wrote:
> Fix the Open Firmware (OF) path property for sun4v SPARC systems.
> These platforms do not have a /sas/ within their path.  Over time
> different OF addressing schemes have been supported. There
> is no generic addressing scheme that works across every HBA.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

In general Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Just a few comments below...

> ---
> V2:
>   - Requested coding style changes
> ---
>  grub-core/osdep/linux/ofpath.c |  148 +++++++++++++++++++++++++++++++++++++++-
>  1 files changed, 145 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/osdep/linux/ofpath.c b/grub-core/osdep/linux/ofpath.c
> index dce4e59..5369508 100644
> --- a/grub-core/osdep/linux/ofpath.c
> +++ b/grub-core/osdep/linux/ofpath.c
> @@ -38,6 +38,46 @@
>  #include <errno.h>
>  #include <ctype.h>
>
> +#ifdef __sparc__

I have discussed this with Vladimir. It looks that this will not
work if you try to cross-install SPARC GRUB2 binary using e.g.
x86 grub-install. By default it should work. However, we will also
have other issues here, like lack of access to OF firmware/paths,
which make such configs unusable anyway. So, I would leave this patch
as is for time being. If somebody cares then he/she should fix it.

Anyway, I will add something like that into the commit message before committing.

> +typedef enum
> +  {
> +    GRUB_OFPATH_SPARC_WWN_ADDR = 1,
> +    GRUB_OFPATH_SPARC_TGT_LUN,
> +  } ofpath_sparc_addressing;
> +
> +struct ofpath_sparc_hba
> +{
> +  grub_uint32_t device_id;
> +  ofpath_sparc_addressing addressing;
> +};
> +
> +static struct ofpath_sparc_hba sparc_lsi_hba[] = {
> +  /* Rhea, Jasper 320, LSI53C1020/1030. */
> +  {0x30, GRUB_OFPATH_SPARC_TGT_LUN},
> +  /* SAS-1068E. */
> +  {0x50, GRUB_OFPATH_SPARC_TGT_LUN},
> +  /* SAS-1064E. */
> +  {0x56, GRUB_OFPATH_SPARC_TGT_LUN},
> +  /* Pandora SAS-1068E. */
> +  {0x58, GRUB_OFPATH_SPARC_TGT_LUN},
> +  /* Aspen, Invader, LSI SAS-3108. */
> +  {0x5d, GRUB_OFPATH_SPARC_TGT_LUN},
> +  /* Niwot, SAS 2108. */
> +  {0x79, GRUB_OFPATH_SPARC_TGT_LUN},
> +  /* Erie, Falcon, LSI SAS 2008. */
> +  {0x72, GRUB_OFPATH_SPARC_WWN_ADDR},
> +  /* LSI WarpDrive 6203. */
> +  {0x7e, GRUB_OFPATH_SPARC_WWN_ADDR},
> +  /* LSI SAS 2308. */
> +  {0x87, GRUB_OFPATH_SPARC_WWN_ADDR},
> +  /* LSI SAS 3008. */
> +  {0x97, GRUB_OFPATH_SPARC_WWN_ADDR},
> +  {0, 0}
> +};
> +
> +static const int LSI_VENDOR_ID = 0x1000;
> +#endif
> +
>  #ifdef OFPATH_STANDALONE
>  #define xmalloc malloc
>  void
> @@ -338,6 +378,67 @@ vendor_is_ATA(const char *path)
>    return (memcmp(bufcont, "ATA", 3) == 0);
>  }
>
> +#ifdef __sparc__
> +static void
> +check_hba_identifiers (const char *sysfs_path, int *vendor, int *device_id)
> +{
> +  char *ed = strstr (sysfs_path, "host");
> +  size_t path_size;
> +  char *p, *path;
> +  char buf[8];
> +  int fd;
> +
> +  if (!ed)
> +    return;
> +
> +  p = xstrdup (sysfs_path);
> +  ed = strstr (p, "host");
> +
> +  if (!ed)
> +    goto out;

In normal circumstances this will never ever fail.
If you are OK I will drop this "if" before committing.

If there are no objections I will commit this patch in a week or so.

Daniel

