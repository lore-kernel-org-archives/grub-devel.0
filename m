Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg5Ir-0002h6-WE
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 19:19:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg5Ir-0002h1-9S
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:19:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg5Il-0002gO-Tu
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:19:48 -0400
Received: from [199.232.76.173] (port=42571 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg5Il-0002gL-OO
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:19:43 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:56686)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mg5Il-0005Da-8t
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:19:43 -0400
Received: by bwz22 with SMTP id 22so2883369bwz.42
	for <grub-devel@gnu.org>; Tue, 25 Aug 2009 16:19:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=RSAOIQwoyNR+WNcq9O7oqk2BCoMGywVb9B/05lWHFko=;
	b=UKSMrl30yZ4neJYmqznfJXR92Z+/7pajYC5CiNLrcs1wMiiIYHPZ7WZfSeZAajitQC
	QKQvoiACA/uy2eWkXou1eYZCCNfOwT651q0O0pgvsFZmkzxrN+6PHWVsfhu+Shhu7PNz
	okx8yof7wJdU1Npm9C8Bc7U6M4Otqr48PWe2k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=kcWT3IW03erxxyoulG/BIAey1+WQUMcljimCqZSQ1dQc8zuoEh0cWxgMQhh/l/plUJ
	lfX5VAuCaXFa2SGesDFqfKylStC8aiRWATT+U1ojLIcUXywPQigHsDcQnQdLbhBnkw7A
	RQZtZjjdyeb4E8C0hFXoYtxj0av3q5NwYUXbI=
MIME-Version: 1.0
Received: by 10.204.7.156 with SMTP id d28mr2967436bkd.140.1251242382439; Tue, 
	25 Aug 2009 16:19:42 -0700 (PDT)
In-Reply-To: <20090825231044.GB24477@thorin>
References: <d7ead6de0908251555o46128a9cp10f72a1abcbb0811@mail.gmail.com>
	<20090825231044.GB24477@thorin>
Date: Wed, 26 Aug 2009 01:19:42 +0200
Message-ID: <d7ead6de0908251619o34b496ecnf155cea5edb8f985@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Enable bsd.mod on coreboot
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
X-List-Received-Date: Tue, 25 Aug 2009 23:19:49 -0000

On Wed, Aug 26, 2009 at 1:10 AM, Robert Millan<rmh@aybabtu.com> wrote:
> On Wed, Aug 26, 2009 at 12:55:11AM +0200, Vladimir 'phcoder' Serbinenko w=
rote:
>> Tested with grub-qemu. Testers on real hw are welcome. FreeBSD64,
>> NetBSD64, OpenBSD64 and OpenBSD32 work (with 2 previous patches).
>> FreeBSD32 and NetBSD32 try to do BIOS calls and crash.
>
> Please commit.
>
Comitted. Other 2 patches are needed to achieve the result I
mentionned previously
> Thanks
>
You're welcome
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


