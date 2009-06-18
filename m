Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHIsF-000433-6V
	for mharc-grub-devel@gnu.org; Thu, 18 Jun 2009 10:45:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHIsB-0003yR-WE
	for grub-devel@gnu.org; Thu, 18 Jun 2009 10:45:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHIs7-0003w3-No
	for grub-devel@gnu.org; Thu, 18 Jun 2009 10:45:51 -0400
Received: from [199.232.76.173] (port=53615 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHIs7-0003vw-1I
	for grub-devel@gnu.org; Thu, 18 Jun 2009 10:45:47 -0400
Received: from mx20.gnu.org ([199.232.41.8]:33391)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <phcoder@gmail.com>) id 1MHIs6-0007oI-Hi
	for grub-devel@gnu.org; Thu, 18 Jun 2009 10:45:46 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHIs5-0005LC-Q0
	for grub-devel@gnu.org; Thu, 18 Jun 2009 10:45:46 -0400
Received: by bwz22 with SMTP id 22so519258bwz.42
	for <grub-devel@gnu.org>; Thu, 18 Jun 2009 07:45:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=Z87vhVWLXDyUEossyMlJu4xjT/qwUC4ie/gZJh/Inw4=;
	b=IZRiWXnhNbrgEmpvvfLaeg91Pw6RUSKlJQTR8GGsA3Q9JHXocJiDuRIh1Y5tZCKx5W
	oLnLoQYQGkdxZXr1LjxhG/rOLffGikXWN1uax8uUgcI2a7p1m3Ga7ZCSbdcmxXg6owFZ
	PrAjST7xhFCu9BITwaGI6t/Ksn5uRyFNMDFD0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	b=pwT64Jnszl5+qCXzjZz+OZ+tOQulPdiYc9jJk/mTR5gwJdMGyEiudEojZWop26PEtk
	k1ILdBIlhVsyYYtvmFF+HvKdAtsBhyna5ptumEkCuKVhmj7DH9zKTjTX+HfiHLkRlVGL
	cINS3ziCRXJlMcVGluPvMfPhQnhZS9hDEMKsk=
MIME-Version: 1.0
Received: by 10.204.102.14 with SMTP id e14mr1406076bko.183.1245336338787; 
	Thu, 18 Jun 2009 07:45:38 -0700 (PDT)
In-Reply-To: <20090618133828.GA20069@thorin>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090617202913.GA4085@pina.cat> <20090618133828.GA20069@thorin>
Date: Thu, 18 Jun 2009 16:45:38 +0200
Message-ID: <d7ead6de0906180745j8349ce5idd0d5aefeb84acc8@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: david.planella@ubuntu.com
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Thu, 18 Jun 2009 14:45:53 -0000

On Thu, Jun 18, 2009 at 3:38 PM, Robert Millan<rmh@aybabtu.com> wrote:
> On Wed, Jun 17, 2009 at 09:29:13PM +0100, Carles Pina i Estany wrote:
>>
>> Hi,
>>
>> On Jun/17/2009, Vladimir 'phcoder' Serbinenko wrote:
>> > Hello
>> >
>> >
>> > > Comments for next steps to commit the patch are welcomed.
>> >
>> > Quick look revealed that you haven't taken into account my comments ex=
posed
>> > here: =A0http://lists.gnu.org/archive/html/grub-devel/2009-04/msg00181=
.html
>>
>> Right, I will do that improvements soon and send the patch again. I
>> think that I saw it on April and after that I forgot it (it was when I
>> didn't have time...)
>
> Hi Carles,
>
> Could you give an estimate? =A0Ubuntu folks are very interested in this
> feature (if it'll take too long, I might be able to help sorting out
> the issues).
If you want I'll add compilation po to mo to build system.
>
> P.S: Please keep David on CC
>
> Thanks!
>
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


