Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J60Gv-0000n9-D0
	for mharc-grub-devel@gnu.org; Sat, 22 Dec 2007 04:03:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J60Gt-0000lD-Qz
	for grub-devel@gnu.org; Sat, 22 Dec 2007 04:03:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J60Gs-0000jR-1O
	for grub-devel@gnu.org; Sat, 22 Dec 2007 04:03:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J60Gr-0000jC-SY
	for grub-devel@gnu.org; Sat, 22 Dec 2007 04:03:49 -0500
Received: from py-out-1112.google.com ([64.233.166.176])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J60Gr-00030l-Fd
	for grub-devel@gnu.org; Sat, 22 Dec 2007 04:03:49 -0500
Received: by py-out-1112.google.com with SMTP id a73so1644050pye.14
	for <grub-devel@gnu.org>; Sat, 22 Dec 2007 01:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=d/K0YCyBB+8WP+NnyMGwMGMIPz6dRjZL3UVP7ZqIhnw=;
	b=puVrfbcqKO1MQ/spySJlVQhWgD1H9hFBhr1iob4E2TQIVzN54DNRENgB2GVXgIpqpc+TiuO3bVpEVw5BiZtQiqD16hEM9mVik+CedZ9r5FKEXtFobKKMadURuUfTDBuaewA8gTcUKTU4ctWNZG3bFAdsDeLsQLyLbfp/kOQQ0v8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=vJW3nQ/DiPrd30vH7Fzhtx4Pl8B8St0kshqShE8HHFXvb/dZqsDvScxJDbcVqnSL2J8SVE8fl0S1Kh9bgU4r2OzQ4kyPJqF7uRxbW/hm3ueRfeZQXnwvYDrew/FmSXbVT1G93Ylre9NKyR1qwJQrAcJPYwL3wfaff+YFjEhOWwA=
Received: by 10.35.110.13 with SMTP id n13mr2541665pym.26.1198314228634;
	Sat, 22 Dec 2007 01:03:48 -0800 (PST)
Received: by 10.35.76.20 with HTTP; Sat, 22 Dec 2007 01:03:48 -0800 (PST)
Message-ID: <ca0f59980712220103k7dcdded8wbeaa303c2c1e10ec@mail.gmail.com>
Date: Sat, 22 Dec 2007 17:03:48 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <200712220906.33867.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712211050i1651eb20k52a219b333e94f4d@mail.gmail.com>
	<20071221190450.GA23118@thorin> <200712220906.33867.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Creating grub/grub2/grldr.mbr bootrom with makerom
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 22 Dec 2007 09:03:52 -0000

On Dec 22, 2007 4:06 PM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> On Friday 21 December 2007 20:04, Robert Millan wrote:
> > How well does compression work for GRUB 2 ?  core.img is already compressed
> > (with lzo); if LZMA makes better results perhaps it'd be a good idea to
> > switch.
>
> It's not that simple. LZO was chosen instead of gzip, because of the size
> requirement on PC. To preserve safety, we need to keep the core part less
> than 31.5KB (63 sectors).
>
> The size is the sum of non-compressable bootstrap code, decompression code and
> compressed code + data. When I made an experiment in PUPA, although gzip had
> a better compression ratio, due to the decompression code size, LZO won.
>
> I don't know precisely, but I suspect that decompression code for LZMA would
> be slightly larger than gzip's (IIRC, a range coder is likely to require more
> code and data). So I don't expect that LZMA can replace the current usage of
> LZO in normal PC so easily.

The decompression code for LZMA is very small, i use -Os option to
compile LzmaDecode.c, the result is about 2.8K.

-- 
Bean


