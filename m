Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gHt6S-0002uo-Fm
	for mharc-grub-devel@gnu.org; Wed, 31 Oct 2018 12:12:20 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39756)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ross.philipson@oracle.com>) id 1gHt6P-0002tP-SI
	for grub-devel@gnu.org; Wed, 31 Oct 2018 12:12:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ross.philipson@oracle.com>) id 1gHt6L-0005yF-L0
	for grub-devel@gnu.org; Wed, 31 Oct 2018 12:12:17 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:60146)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <ross.philipson@oracle.com>)
	id 1gHt6H-0005vt-Or
	for grub-devel@gnu.org; Wed, 31 Oct 2018 12:12:11 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9VGBMip043206; Wed, 31 Oct 2018 16:12:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=subject : to : cc :
	references : from : message-id : date : mime-version : in-reply-to :
	content-type : content-transfer-encoding; s=corp-2018-07-02;
	bh=NK0pIh2Ft/K4nKlY9JuUPeI/+h9hur5y8JBHRYYWe8A=;
	b=slLwAHl5e9B059eANrAZNF6Y1hkfjt0zE9HSZubWJaZqUJvn+q01JmlznVNoPEj/5jdN
	qIe4mBKc1+I8lBoUWB66EK3p0IzdBVJyzmZ90JJpPdYfuTJkihxmKTW5uTzcVH0ZbvhD
	/nwNlvPm51c84ojeHXFsqAlDnPcd+2Ff2mDkRvPKudYXUeQfRaC2CkQJhH7hCkCNxTYx
	KZp2OOUnUIE5+N0invt+vBrO2C8Yh8c/fRLvvXomKZFWBbZo23otgBcQj/LWMZBI8EvX
	Qgmoo0Yax4KnlVoAeCOwLZmSgDhp2y0+32qlL7oZpLDW66qcHS5RgvkZvj32StSFZNVD
	vQ== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2nducm8s96-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 31 Oct 2018 16:12:00 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9VGBwlq002725
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 31 Oct 2018 16:11:58 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w9VGBvtm013386;
	Wed, 31 Oct 2018 16:11:57 GMT
Received: from [10.152.34.61] (/10.152.34.61)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 31 Oct 2018 09:11:57 -0700
Subject: Re: [PATCH v4 0/9] verifiers: Framework and EFI shim lock verifier
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: dpsmith.dev@gmail.com, eric.snowberg@oracle.com, javierm@redhat.com,
	jonmccune@google.com, kanth.ghatraju@oracle.com, keng-yu.lin@hpe.com,
	konrad.wilk@oracle.com, leif.lindholm@linaro.org, mjg59@srcf.ucam.org, 
	phcoder@gmail.com, philip.b.tricca@intel.com
References: <1540905178-28655-1-git-send-email-daniel.kiper@oracle.com>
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
Message-ID: <cedc21e0-ff0d-3ed2-8a23-2c9feee7f96f@oracle.com>
Date: Wed, 31 Oct 2018 12:11:14 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.5.2
MIME-Version: 1.0
In-Reply-To: <1540905178-28655-1-git-send-email-daniel.kiper@oracle.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9063
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810310134
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Wed, 31 Oct 2018 16:12:19 -0000

On 10/30/2018 09:12 AM, Daniel Kiper wrote:
> Hi all,
> 
> Another stab at verifiers framework and EFI shim lock verifier. This time
> I have dived into Vladmir code and cleaned it up. I have improved shim_lock
> code and added some doc too. So, right now patchset is in quite good shape.
> Please take a look.
> 
> Daniel
> 
>  docs/grub-dev.texi                           |   58 ++
>  docs/grub.texi                               |   15 +
>  grub-core/Makefile.core.def                  |   15 +-
>  grub-core/commands/acpi.c                    |    2 +-
>  grub-core/commands/blocklist.c               |    4 +-
>  grub-core/commands/cat.c                     |    2 +-
>  grub-core/commands/cmp.c                     |    4 +-
>  grub-core/commands/efi/loadbios.c            |    4 +-
>  grub-core/commands/efi/shim_lock.c           |  141 ++++
>  grub-core/commands/file.c                    |    5 +-
>  grub-core/commands/hashsum.c                 |   22 +-
>  grub-core/commands/hexdump.c                 |    2 +-
>  grub-core/commands/i386/pc/play.c            |    2 +-
>  grub-core/commands/keylayouts.c              |    2 +-
>  grub-core/commands/legacycfg.c               |    2 +-
>  grub-core/commands/loadenv.c                 |   24 +-
>  grub-core/commands/ls.c                      |    8 +-
>  grub-core/commands/minicmd.c                 |    5 +-
>  grub-core/commands/nativedisk.c              |    3 +-
>  grub-core/commands/parttool.c                |    2 +-
>  grub-core/commands/pgp.c                     | 1019 +++++++++++++++++++++++++
>  grub-core/commands/search.c                  |    4 +-
>  grub-core/commands/test.c                    |    4 +-
>  grub-core/commands/testload.c                |    2 +-
>  grub-core/commands/testspeed.c               |    2 +-
>  grub-core/commands/verifiers.c               |  228 ++++++
>  grub-core/commands/verify.c                  | 1042 --------------------------
>  grub-core/disk/loopback.c                    |    3 +-
>  grub-core/efiemu/main.c                      |    2 +-
>  grub-core/font/font.c                        |    4 +-
>  grub-core/fs/zfs/zfscrypt.c                  |    2 +-
>  grub-core/gettext/gettext.c                  |    2 +-
>  grub-core/gfxmenu/theme_loader.c             |    2 +-
>  grub-core/io/bufio.c                         |    8 +-
>  grub-core/io/gzio.c                          |    5 +-
>  grub-core/io/lzopio.c                        |    6 +-
>  grub-core/io/offset.c                        |    7 +-
>  grub-core/io/xzio.c                          |    6 +-
>  grub-core/kern/dl.c                          |    2 +-
>  grub-core/kern/elf.c                         |    4 +-
>  grub-core/kern/file.c                        |   22 +-
>  grub-core/lib/cmdline.c                      |    9 +-
>  grub-core/lib/syslinux_parse.c               |    2 +-
>  grub-core/loader/arm/linux.c                 |    8 +-
>  grub-core/loader/arm64/linux.c               |   10 +-
>  grub-core/loader/efi/chainloader.c           |    2 +-
>  grub-core/loader/i386/bsd.c                  |   22 +-
>  grub-core/loader/i386/coreboot/chainloader.c |    2 +-
>  grub-core/loader/i386/linux.c                |   18 +-
>  grub-core/loader/i386/multiboot_mbi.c        |   16 +-
>  grub-core/loader/i386/pc/chainloader.c       |    4 +-
>  grub-core/loader/i386/pc/freedos.c           |    2 +-
>  grub-core/loader/i386/pc/linux.c             |   15 +-
>  grub-core/loader/i386/pc/ntldr.c             |    2 +-
>  grub-core/loader/i386/pc/plan9.c             |   13 +-
>  grub-core/loader/i386/pc/pxechainloader.c    |    2 +-
>  grub-core/loader/i386/pc/truecrypt.c         |    2 +-
>  grub-core/loader/i386/xen.c                  |   14 +-
>  grub-core/loader/i386/xen_file.c             |    2 +-
>  grub-core/loader/i386/xnu.c                  |    2 +-
>  grub-core/loader/ia64/efi/linux.c            |    7 +
>  grub-core/loader/linux.c                     |    6 +-
>  grub-core/loader/macho.c                     |    4 +-
>  grub-core/loader/mips/linux.c                |   10 +-
>  grub-core/loader/multiboot.c                 |    8 +-
>  grub-core/loader/multiboot_mbi2.c            |   13 +-
>  grub-core/loader/powerpc/ieee1275/linux.c    |    5 +-
>  grub-core/loader/sparc64/ieee1275/linux.c    |    5 +-
>  grub-core/loader/xnu.c                       |   25 +-
>  grub-core/loader/xnu_resume.c                |    4 +-
>  grub-core/normal/autofs.c                    |   11 +-
>  grub-core/normal/crypto.c                    |    2 +-
>  grub-core/normal/dyncmd.c                    |    2 +-
>  grub-core/normal/main.c                      |    2 +-
>  grub-core/normal/term.c                      |    2 +-
>  grub-core/video/readers/jpeg.c               |    2 +-
>  grub-core/video/readers/png.c                |    2 +-
>  grub-core/video/readers/tga.c                |    2 +-
>  include/grub/bufio.h                         |    6 +-
>  include/grub/dl.h                            |   13 +
>  include/grub/elfload.h                       |    2 +-
>  include/grub/file.h                          |  154 ++--
>  include/grub/lib/cmdline.h                   |    5 +-
>  include/grub/list.h                          |    1 +
>  include/grub/machoload.h                     |    3 +-
>  include/grub/verify.h                        |   78 ++
>  util/grub-fstest.c                           |    6 +-
>  util/grub-mount.c                            |    6 +-
>  88 files changed, 1949 insertions(+), 1282 deletions(-)
> 
> Daniel Kiper (5):
>       bufio: Use grub_size_t instead of plain int for size
>       verifiers: Add possibility to defer verification to other verifiers
>       verifiers: Rename verify module to pgp module
>       dl: Add support for persistent modules
>       efi: Add EFI shim lock verifier
> 
> Vladimir Serbinenko (4):
>       verifiers: File type for fine-grained signature-verification controlling
>       verifiers: Framework core
>       verifiers: Add possibility to verify kernel and modules command lines
>       verifiers: Add the documentation
> 

This version of the patch set looks good to me.

Reviewed-by: Ross Philipson <ross.philipson@oracle.com>

