Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N47hE-00059N-Ah
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 02:44:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N47hB-000590-V5
	for grub-devel@gnu.org; Sat, 31 Oct 2009 02:44:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N47h7-000584-4A
	for grub-devel@gnu.org; Sat, 31 Oct 2009 02:44:17 -0400
Received: from [199.232.76.173] (port=36555 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N47h6-000581-Tt
	for grub-devel@gnu.org; Sat, 31 Oct 2009 02:44:12 -0400
Received: from mx20.gnu.org ([199.232.41.8]:55356)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <andrew.p.clausen@gmail.com>)
	id 1N47h6-00005o-9E
	for grub-devel@gnu.org; Sat, 31 Oct 2009 02:44:12 -0400
Received: from mail-pz0-f192.google.com ([209.85.222.192])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrew.p.clausen@gmail.com>) id 1N47h5-0006Wq-Mh
	for grub-devel@gnu.org; Sat, 31 Oct 2009 02:44:11 -0400
Received: by pzk30 with SMTP id 30so2443859pzk.24
	for <grub-devel@gnu.org>; Fri, 30 Oct 2009 23:44:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=qsxH9HQf4Ij3Ht7gEU3dzlbDBdkROM0e9awSKKlMZUU=;
	b=w0V1UbSonU5hGQsToKTZPBeMG8n7Q7Zy7+631DFpGN0wPfj5f5BmSAf7Kw7uiJpQtU
	MRaYQd2O1cwPchzsFMmvZ4zejmX9sTE8x/9oOcWp3F/sJktkvTi4ejtaAPWBmP8MzC17
	p8p4RDd5g8SYI0JEBd4OzLTfNwJqT1wUzrYhs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=lBjbn8vMD1CI0I75MxuPUxzUrix4hxu8z627TK/kY/fRwNnsn1FzjZaYjtW3D6xSvD
	SAWLiaWk71NQHBX2/EcJDK8PplNNaRtFbH6q2TzY8Ucy+BI/7QpPUMqj2cHU/zkVYxSn
	2dUi9/opHiuZn12bmsJQrFPmP3NXVmcxomsmE=
MIME-Version: 1.0
Sender: andrew.p.clausen@gmail.com
Received: by 10.140.186.10 with SMTP id j10mr113428rvf.195.1256971448979; Fri, 
	30 Oct 2009 23:44:08 -0700 (PDT)
In-Reply-To: <20091030224639.GA32482@thorin>
References: <57a6d2110910290758i23de79c1y2b87513f674023b@mail.gmail.com>
	<20091030185759.GA30150@thorin>
	<57a6d2110910301219w236e2472oa28e726d7876e4ae@mail.gmail.com>
	<20091030224639.GA32482@thorin>
Date: Sat, 31 Oct 2009 02:44:08 -0400
X-Google-Sender-Auth: 42897977e8507ae5
Message-ID: <57a6d2110910302344x4209dcb4mb745e30487ad7428@mail.gmail.com>
From: Andrew Clausen <clausen@econ.upenn.edu>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [patch] grub incorrectly identifies ext3 as fat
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
X-List-Received-Date: Sat, 31 Oct 2009 06:44:18 -0000

Hi,

2009/10/30 Robert Millan <rmh@aybabtu.com>:
>> What about probing in the boot-loader?
>
> It's too late then. =C2=A0grub-install needs to know which filesystem mod=
ule has
> to be included in core.img.

What if the core.img contains modules for 2 or more file systems?

Cheers,
Andrew


