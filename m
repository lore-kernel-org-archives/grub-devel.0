Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gUvl2-00013T-RJ
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2018 10:40:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53299)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ross.philipson@oracle.com>) id 1gUvkx-00011v-Ou
	for grub-devel@gnu.org; Thu, 06 Dec 2018 10:40:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ross.philipson@oracle.com>) id 1gUvku-0007Nw-F3
	for grub-devel@gnu.org; Thu, 06 Dec 2018 10:40:03 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:38434)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <ross.philipson@oracle.com>)
	id 1gUvku-0007N9-3o
	for grub-devel@gnu.org; Thu, 06 Dec 2018 10:40:00 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wB6FdOaA063821; Thu, 6 Dec 2018 15:39:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=subject : to : cc :
	references : from : message-id : date : mime-version : in-reply-to :
	content-type : content-transfer-encoding; s=corp-2018-07-02;
	bh=rSqynva2TojLGlz1CLEcEOuuV2JXmgN81/LQumx0QHk=;
	b=fUXhr+cRFbbBjj7tC4jVdrgizj4/cZVQnEXmeLBbuZUWiWRfuJMtg5Rl1vXa1/U81Gol
	rNor6CgzykJmhY/y9gUGoatTU7PzcSMxt7hXTxD8QUJuEV1+xuP1NJmI1CALe6otlRTl
	578W9GVMXI+XzcXreKz0T0p4CcQ9lZtrXJfbeOZAj34wCOs0Cz5Xf2uHy8UL6Gbkkf1Z
	FSqRCC4dYyRoxg7j7WomUyCwjKavOF1uRZdOgiyuA+FWxZfzx1H4dJnpshX5M6/c+Alk
	f2ckEhK8T1nWS9lhCNH0NydLpqAlllgq10E/C6AKwXQqGbrWiuLGLaYVAw38xQoK3aOf
	RA== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2130.oracle.com with ESMTP id 2p3ftfcwhg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 06 Dec 2018 15:39:54 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wB6Fdrpx022048
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 6 Dec 2018 15:39:54 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wB6FdrUA013721;
	Thu, 6 Dec 2018 15:39:53 GMT
Received: from [10.152.34.61] (/10.152.34.61)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 06 Dec 2018 07:39:52 -0800
Subject: Re: [GRUB PATCH 2/2] verifiers: ARM Xen fallout cleanup
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org,
	xen-devel@lists.xenproject.org
Cc: farrah.chen@intel.com, fu.wei@linaro.org, julien.grall@arm.com,
	lee.jones@linaro.org, leif.lindholm@linaro.org, phcoder@gmail.com,
	xudong.hao@intel.com
References: <20181206134033.19884-1-daniel.kiper@oracle.com>
	<20181206134033.19884-3-daniel.kiper@oracle.com>
From: Ross Philipson <ross.philipson@oracle.com>
Openpgp: preference=signencrypt
Autocrypt: addr=ross.philipson@oracle.com; keydata=
	xsBNBFtHZ04BCADHhtvMImplKfIEOytU7ZH4haZ9eFAqZpGeIpG9D+pzTCuReM2/49bvgNoI
	e1xuiQFO+UEJ8FjedFjDdqY7fSw3xVdX9gLwD1Rmw0Dadc1w6sGbcoOQLHcglesu+BmcKBtU
	tWQZkzCpEShN4etgZThk8469YnAvO08vNZsrizgrpD90T7mEYiNXxIkX87sPGbnBrL1X7RvZ
	TaRXfE8174W+XVwGEpSiO/GjRgLW8+DFZB5MgXpCR993+U1YT9Lz97/MRzr4hqcOYry6LBYi
	s8dOly4oP7gK15oW8Xap9+ur0Jd8Vy8o99Axq+7yunF+2KE2SwP3/w8H3VDpx7EeDhWDABEB
	AAHNKlJvc3MgUGhpbGlwc29uIDxyb3NzLnBoaWxpcHNvbkBvcmFjbGUuY29tPsLAlAQTAQgA
	PgIbAwULCQgHAgYVCgkICwIEFgIDAQIeAQIXgBYhBFsN7r6v0OZTCaJ1wdpHdTZHiMYcBQJb
	R2eBBQkJZgGzAAoJENpHdTZHiMYcPYcH/Rlp3/F3P4/2i/W0F4yQDVD6rAkejCws4KlbgC5D
	Slkdvk6j8jOW/HNeIY3n+a3mW0iyyhZlipgYAqkK1loDiDxJjc2eUaHxiYWNLQ4CwIj2EC27
	AWCp6hgwHNWmZrdeNbM/Z6LTFQILx5xzgX+86KNqzFV7gOcAaS2qBVz1D83dgrFZaGaao918
	nvfe+SnImo0GaEf8nVDKgsD2zfzMBkk4q/E0mrEADFXwBHSvNCnVyrCN6Ve0dHWgI7SszUDt
	7v01zbGPR5mRfGuyC9gykd2SDCw5/Q27RMWfaPFL/dtiZBljUzb2yW5jicZAz7zNdDcBSUGR
	r//wxtG4k/dBrMXOwE0EW0dnTwEIAPelEnLDnfJnHdFR+1Thrvv3Udt/1cjqQfHqH4F8zef/
	MsIcPV1skL7qPUYD+CrbasvmqhlPxtJAtN68inPa70fA2g0PtNmLUH1NBb2e6EjOoVZg9ais
	BWfdYUITZouOXs2zCTFsoNWjTJANnXxexbTf1ZEqfzlVtQK+xAnXl3kiL4Y47VMbgDkGedhw
	3ZMWQ2zMMZqYJkPYhtlTXtedhV91DL1347ULwHsvkUJDZ0gL+WU6tYhsCOOiD61x58PfUiFb
	/WkZEPxb96dSSSWrTlLlBWSSD24RnhfbJjfsXeSu9s4XldmGTDkj7jclMVU1xV0BUfqEwhVn
	xR8FlC+dZvkAEQEAAcLAfAQYAQgAJgIbDBYhBFsN7r6v0OZTCaJ1wdpHdTZHiMYcBQJbR2eB
	BQkJZgGyAAoJENpHdTZHiMYcDIAIAIRJrKjIStRvLsOOCX92s9XJPUjrC/xmtVsqVviyFWIC
	QRPQzDE+bDSvRazudBHmcPW+BOOB5B+p7zKZzOGoZV2peG8oA/Y8oCxOYBtpbBaZ5KJexm/g
	BbnJUwb3uhmKtDShHGUCmtq8MZBJBr6Q6xHprOU8Qnzs9Jea8NVwaz9O226Rrg4XVv/sK1Lh
	++xZfhi7YqKWdx5vdfdnX1xWe8ma0eXLeCDh3V6Ys+Habw1jEbMuafrcVzAbp1rMt2Lju1ls
	BNAoxeViK7QXWfwGTmGJP++jHmo99gMqEtiohf+37N0oS6uYu6kaE7PxsEcOjWKJxW/DdgwO
	eFq+D6xuiKk=
Message-ID: <41a31fbc-f8ae-941d-889f-99a28b77f35c@oracle.com>
Date: Thu, 6 Dec 2018 10:39:27 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <20181206134033.19884-3-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9098
	signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1812060133
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Thu, 06 Dec 2018 15:40:07 -0000

On 12/06/2018 08:40 AM, Daniel Kiper wrote:
> ARM Xen fallout cleanup after commit ca0a4f689 (verifiers: File type for
> fine-grained signature-verification controlling).
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/loader/arm64/xen_boot.c | 8 ++++----
>  include/grub/file.h               | 5 +++++
>  2 files changed, 9 insertions(+), 4 deletions(-)
> 
> diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen_boot.c
> index 33a855df4..a742868a4 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -429,9 +429,9 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__((unused)),
>  
>    grub_dprintf ("xen_loader", "Init module and node info\n");
>  
> -  if (nounzip)
> -    grub_file_filter_disable_compression ();
> -  file = grub_file_open (argv[0]);
> +  file = grub_file_open (argv[0], GRUB_FILE_TYPE_XEN_MODULE
> +			 | (nounzip ? GRUB_FILE_TYPE_NO_DECOMPRESS
> +			    : GRUB_FILE_TYPE_NONE));

Same question, how did this compile if you were missing an argument? I
guess maybe you were not building xen bits in and you missed fixing this up?

>    if (!file)
>      goto fail;
>  
> @@ -463,7 +463,7 @@ grub_cmd_xen_hypervisor (grub_command_t cmd __attribute__ ((unused)),
>        goto fail;
>      }
>  
> -  file = grub_file_open (argv[0]);
> +  file = grub_file_open (argv[0], GRUB_FILE_TYPE_XEN_HYPERVISOR);
>    if (!file)
>      goto fail;
>  
> diff --git a/include/grub/file.h b/include/grub/file.h
> index 9aae46355..cbbd29465 100644
> --- a/include/grub/file.h
> +++ b/include/grub/file.h
> @@ -42,6 +42,11 @@ enum grub_file_type
>      /* Multiboot module.  */
>      GRUB_FILE_TYPE_MULTIBOOT_MODULE,
>  
> +    /* Xen hypervisor - used on ARM only. */
> +    GRUB_FILE_TYPE_XEN_HYPERVISOR,
> +    /* Xen module - used on ARM only. */
> +    GRUB_FILE_TYPE_XEN_MODULE,
> +
>      GRUB_FILE_TYPE_BSD_KERNEL,
>      GRUB_FILE_TYPE_FREEBSD_ENV,
>      GRUB_FILE_TYPE_FREEBSD_MODULE,
> 


