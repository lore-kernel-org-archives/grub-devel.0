Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MiluC-00077p-9o
	for mharc-grub-devel@gnu.org; Wed, 02 Sep 2009 05:13:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MiluA-000774-Er
	for grub-devel@gnu.org; Wed, 02 Sep 2009 05:13:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Milu5-00075n-Gy
	for grub-devel@gnu.org; Wed, 02 Sep 2009 05:13:25 -0400
Received: from [199.232.76.173] (port=34114 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Milu5-00075k-DL
	for grub-devel@gnu.org; Wed, 02 Sep 2009 05:13:21 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:42356)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Milu5-0003Iz-4G
	for grub-devel@gnu.org; Wed, 02 Sep 2009 05:13:21 -0400
Received: by bwz22 with SMTP id 22so689806bwz.42
	for <grub-devel@gnu.org>; Wed, 02 Sep 2009 02:13:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=UI8UqJ0C6528CNsKNETndYcsbaAqGQ8IiNY6IzRTjvo=;
	b=VSPbx3K8tmBcjTgotj7a5c04DXSZQ/mOtDYkF4VAt8WLNj3Dckq/URKeo0QOIkMLpK
	PkI6cTMqonhnHdAUTNGr+VxBBhFKvA/+cMqwdUoK1VAY36N0X6Sk5xzBMOd/ZlAwlqxD
	KQunYXgJUhlFG1WB7dKREo0JGX6ZadyZoeEKY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=nLEPMAq8EdehMO+g8WeDOkjBSwhWWj40+jCEotqZlmliTkCfwAoKjhNQU1U4LEgVME
	p58k6gDffohzP4jwATWH+z/FKo/eQbUDbshh1Jp9uUtkptkWfftTDucwPQCAmxAO0/jL
	VHF+BDTyHorMLJQYbN3mDys0ZbYxyZ2yjUgFY=
MIME-Version: 1.0
Received: by 10.204.150.65 with SMTP id x1mr6494386bkv.6.1251882799929; Wed, 
	02 Sep 2009 02:13:19 -0700 (PDT)
In-Reply-To: <20090902090651.GN13423@riva.ucam.org>
References: <20090902090651.GN13423@riva.ucam.org>
Date: Wed, 2 Sep 2009 11:13:19 +0200
Message-ID: <d7ead6de0909020213l36d1eb9cu42b91078689d0fe6@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Some documentation updates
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
X-List-Received-Date: Wed, 02 Sep 2009 09:13:26 -0000

On Wed, Sep 2, 2009 at 11:06 AM, Colin Watson<cjwatson@ubuntu.com> wrote:
> I'm afraid I temporarily ran out of steam at this point, so there are
> still lots of commands to go, but here's a start. Does this look OK?
>
> 2009-09-02 =A0Colin Watson =A0<cjwatson@ubuntu.com>
>
> =A0 =A0 =A0 =A0* docs/grub.texi: Describe one-based partition numbering.
> =A0 =A0 =A0 =A0Document acpi, blocklist, crc, export, insmod, keystatus, =
ls,
> =A0 =A0 =A0 =A0set, and unset commands.
>
Could you perhaps explicitly mention sections updated?
> -example is @samp{(hd0,0)/boot/grub/menu.lst}. This means the file
> +example is @samp{(hd0,1)/boot/grub/menu.lst}. This means the file
> =A0@file{/boot/grub/menu.lst} in the first partition of the first hard
Please remove references to menu.lst. It's not wrong in this context
but still confusing

Other than this patch is good. I don't think it needs more review. You
can commit it.
--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


