Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SMLjY-00047p-KY
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2012 12:03:24 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39785)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMLjS-000472-D7
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:03:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMLjQ-0005Bu-Fp
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:03:17 -0400
Received: from mail-qc0-f169.google.com ([209.85.216.169]:59921)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SMLjQ-0005BW-51
	for grub-devel@gnu.org; Mon, 23 Apr 2012 12:03:16 -0400
Received: by qcsd16 with SMTP id d16so8122383qcs.0
	for <grub-devel@gnu.org>; Mon, 23 Apr 2012 09:03:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=YwcO0SeZlZvGRrdZXnjon647pJiUjt1AfhuoHQiY08g=;
	b=PbrB8BlVTCyXML55kllALI858T57522VgXkHMV1N+5E6HWeUosbD33nDywDst4uZE2
	mVr163tawyPBbiZJxemCdBFc8KhJH+vhChvtUq+12DYigWenccBfjww+rRdM128lJfum
	JpMVUbyI7SWek6T7X6NsKLRpTJWBIvIzUq1d1AMzz+6nvU/sS2ShTo4uEDb1rFq78VkS
	z8VfCVS2AVRClv7+JUrwPiBxMD7kjWv8bOPbosB6+zCw4h+uwdGJLn6DwemsPAFQd63M
	6siWHEuYPUcPP+BdDpWRXOD6EbrB5Jz18yWNkDByCHSoEzWGIV5w/KRMaD9/5fk/UNIi
	u7vQ==
MIME-Version: 1.0
Received: by 10.224.195.195 with SMTP id ed3mr3459473qab.65.1335196994304;
	Mon, 23 Apr 2012 09:03:14 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Mon, 23 Apr 2012 09:03:14 -0700 (PDT)
In-Reply-To: <4F957816.9030104@gmail.com>
References: <CAF-6-Q2=O+waSt9jaWvEzMHj5iHRBFP7TejncQ8n-S6X4Weuqw@mail.gmail.com>
	<4F956F96.6030502@gmail.com>
	<CAF-6-Q0BtFC6S0fdoUz+yRL=NGVzHBAduHcgE2OJfLBLEPJ-RA@mail.gmail.com>
	<4F957816.9030104@gmail.com>
Date: Tue, 24 Apr 2012 00:03:14 +0800
Message-ID: <CAF-6-Q0RSmZfx1hYShNjhi=eG_Dkn=8NBDB+FehEsnxv5Gj5_g@mail.gmail.com>
Subject: Re: [PATCH] bug fix for ntfs
From: Bean <bean123ch@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.169
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Apr 2012 16:03:23 -0000

Hi,

2012/4/23 Vladimir '=F6-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Have you tried with ntfs-3g?
> Also if the problem is with only one directory, it's better if it stays
> the way it is. The only quirk associated with false assumption about
> case-sensitivity is the need to reference the name in correct case which
> should be done anyway. If you wrongly assume case insensitivity some
> files may become inaccessible with is more serious.
> OS may forbid some file names without it being FS limitation (conversely
> OS may fail to enforce FS limitation like an old trick with ".." in the
> root directory)
>

I did some testing and found more serious issue, it seems directories
like Windows, Users has disappeared. I need more testing to find the
problem.

>>>> 2, Previous version doesn't return blocklist information for small
>>>> files embed in MFT, this patch fixes it. For example, create a
>>>> 512-byte file test in ntfs and try this command:
>>>>
>>>> grub-fstest /ntfs.img blocklist /test
>>> It looks like this part of patch has issues. Like that it doesn't handl=
e
>>> the case when the read is split across 2 sectors or if MFT entry is at
>>> offset >=3D1024. Or that it adds some checks (like "invalid mft offset"=
)
>>> which weren't there previously and which would make GRUB bail out on
>>> weird FS even if user doesn't want blocklists.
>> MFT in ntfs is only 1024 bytes, and it must be sector aligned, so if
>> this test fails, there is serious problem with the fs (or the driver).
> Is it true for 4K sector NTFS?

Yeah, I've tried 64K block size and MFT is still 1024 bytes, it just
pack multiple MFT in a single allocation unit.

--=20
Best wishes
Bean

