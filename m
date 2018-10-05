Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g8SgZ-0002s1-M7
	for mharc-grub-devel@gnu.org; Fri, 05 Oct 2018 12:10:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37075)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ross.philipson@oracle.com>) id 1g8SgW-0002nW-B1
	for grub-devel@gnu.org; Fri, 05 Oct 2018 12:10:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ross.philipson@oracle.com>) id 1g8SgR-0002nj-3S
	for grub-devel@gnu.org; Fri, 05 Oct 2018 12:10:36 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:60860)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <ross.philipson@oracle.com>)
	id 1g8SgQ-0002Qb-ND
	for grub-devel@gnu.org; Fri, 05 Oct 2018 12:10:30 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w95G9bIp007000; Fri, 5 Oct 2018 16:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=subject : to : cc :
	references : from : message-id : date : mime-version : in-reply-to :
	content-type : content-transfer-encoding; s=corp-2018-07-02;
	bh=cew2v7cHOfbtgT690IJYcu1Bag9RWNn0ERP7YqtmhMM=;
	b=Ysd8VTO9AiA8YZn4wwTQMAx3n6gPSptvPyb2bUyJlKmxrvhREYjM7meiTjj1/bbpIFz+
	2CQCuUQ/JO3TzsVgCUOvstSXoio1IgpVZ5wkCbZGTDX/fC+t3nOLTzJeEvcbFbeBUmJ8
	UhxQceR7sY7u+QyZ/h2y9cl7QuBpcwKCrmOh5YKDxyKNmy9hW6o5E20yl9uTrCLuW8Kz
	+AXUdhBiRrp+MZ+uTyxDvp1KOvYUvbBhMs8/oz+NiuuG9KgRU/aRFms1m6YF1pSGKx92
	zEs9UoQm9YBtmB06GmXWfBZROaMjMTaXMU3+iljnArKGE7QCn7WLCoBtKg4k+8kqZCaT
	rg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2mt21rkkgt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 05 Oct 2018 16:10:18 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w95GAHel015427
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 5 Oct 2018 16:10:17 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w95GAEJL024129;
	Fri, 5 Oct 2018 16:10:14 GMT
Received: from [10.152.34.61] (/10.152.34.61)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 05 Oct 2018 09:10:14 -0700
Subject: Re: [PATCH v3 4/8] verifiers: Add possibility to defer verification
	to other verifiers
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: dpsmith.dev@gmail.com, eric.snowberg@oracle.com, javierm@redhat.com,
	jonmccune@google.com, kanth.ghatraju@oracle.com, keng-yu.lin@hpe.com,
	konrad.wilk@oracle.com, leif.lindholm@linaro.org, mjg59@srcf.ucam.org, 
	phcoder@gmail.com, philip.b.tricca@intel.com
References: <1538559415-6233-1-git-send-email-daniel.kiper@oracle.com>
	<1538559415-6233-5-git-send-email-daniel.kiper@oracle.com>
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
Message-ID: <d3d2f8e2-7660-c3fa-45a5-48e1266e52a5@oracle.com>
Date: Fri, 5 Oct 2018 12:09:43 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <1538559415-6233-5-git-send-email-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9037
	signatures=668706
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810050162
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Fri, 05 Oct 2018 16:10:37 -0000

On 10/03/2018 05:36 AM, Daniel Kiper wrote:
> This way if a verifier requires verification of a given file it can
> defer task to other verifier if it is not able to do it itself. E.g.
> shim_lock verifier, posted as a subsequent patch, is able to verify
> only PE files. This means that it is not able to verify any of GRUB2
> modules which have to be trusted on UEFI systems with secure boot
> enabled. So, it can defer verification to other verifier, e.g. PGP one.
> 
> I silently assume that other verifiers are trusted and will do good
> job for us. Or at least they will not do any harm.
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/commands/verify_helper.c |   23 ++++++++++++++++++++---
>  include/grub/verify.h              |    3 ++-
>  2 files changed, 22 insertions(+), 4 deletions(-)
> 
> diff --git a/grub-core/commands/verify_helper.c b/grub-core/commands/verify_helper.c
> index 7effc5f..ba8b03d 100644
> --- a/grub-core/commands/verify_helper.c
> +++ b/grub-core/commands/verify_helper.c
> @@ -83,6 +83,7 @@ grub_verify_helper_open (grub_file_t io, enum grub_file_type type)
>    void *context;
>    grub_file_t ret = 0;
>    grub_err_t err;
> +  int defer = 0;
>  
>    grub_dprintf ("verify", "file: %s type: %d\n", io->name, type);
>  
> @@ -102,13 +103,27 @@ grub_verify_helper_open (grub_file_t io, enum grub_file_type type)
>        err = ver->init (io, type, &context, &flags);
>        if (err)
>  	goto fail_noclose;
> +      if (flags & GRUB_VERIFY_FLAGS_DEFER)
> +	{
> +	  defer = 1;
> +	  continue;
> +	}
>        if (!(flags & GRUB_VERIFY_FLAGS_SKIP_VERIFICATION))
>  	break;
>      }
>  
>    if (!ver)
> -    /* No verifiers wanted to verify. Just return underlying file.  */
> -    return io;
> +    {
> +      if (defer)
> +	{
> +	  grub_error (GRUB_ERR_ACCESS_DENIED,
> +		      N_("verification requested but nobody cares: %s"), io->name);
> +	  goto fail_noclose;
> +	}

I don't really understand the logic here. Is the idea that if it was
deferred and no one in the chain verified it, it ends up being an error?
Why is that?

Also defer has different meanings. I think in this context it means
defer verification to another authority as opposed to defer until later.

> +
> +      /* No verifiers wanted to verify. Just return underlying file. */
> +      return io;
> +    }
>  
>    ret = grub_malloc (sizeof (*ret));
>    if (!ret)
> @@ -160,7 +175,9 @@ grub_verify_helper_open (grub_file_t io, enum grub_file_type type)
>        err = ver->init (io, type, &context, &flags);
>        if (err)
>  	goto fail_noclose;
> -      if (flags & GRUB_VERIFY_FLAGS_SKIP_VERIFICATION)
> +      if (flags & GRUB_VERIFY_FLAGS_SKIP_VERIFICATION ||
> +	  /* Verification done earlier. So, we are happy here. */
> +	  flags & GRUB_VERIFY_FLAGS_DEFER)
>  	continue;
>        err = ver->write (context, verified->buf, ret->size);
>        if (err)
> diff --git a/include/grub/verify.h b/include/grub/verify.h
> index 9f892d8..c385e3d 100644
> --- a/include/grub/verify.h
> +++ b/include/grub/verify.h
> @@ -22,7 +22,8 @@
>  enum grub_verify_flags
>    {
>      GRUB_VERIFY_FLAGS_SKIP_VERIFICATION	= 1,
> -    GRUB_VERIFY_FLAGS_SINGLE_CHUNK	= 2
> +    GRUB_VERIFY_FLAGS_SINGLE_CHUNK	= 2,
> +    GRUB_VERIFY_FLAGS_DEFER		= 4

What is the difference between skip verification and defer?

>    };
>  
>  enum grub_verify_string_type
> 


