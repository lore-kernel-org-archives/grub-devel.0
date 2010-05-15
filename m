Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ODCSr-0001VA-G8
	for mharc-grub-devel@gnu.org; Sat, 15 May 2010 04:11:17 -0400
Received: from [140.186.70.92] (port=46986 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ODCSm-0001UY-KS
	for grub-devel@gnu.org; Sat, 15 May 2010 04:11:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1ODCSk-0003sy-Gl
	for grub-devel@gnu.org; Sat, 15 May 2010 04:11:12 -0400
Received: from mail-vw0-f41.google.com ([209.85.212.41]:56132)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1ODCSk-0003sg-DT
	for grub-devel@gnu.org; Sat, 15 May 2010 04:11:10 -0400
Received: by vws7 with SMTP id 7so1268219vws.0
	for <grub-devel@gnu.org>; Sat, 15 May 2010 01:11:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ipH6DhpMZO5iCJzAhw7D02pO66mNwEXV2fqGd3daxd4=;
	b=eGDFwoGulk+UMRQrdRBciyoMP/7J2sGcH5WelkAJNg5KhVknuQD8+1pNzhIpW4h/lT
	UfscoUIeknS1QD7wKU2D7nAlCDTuhadLRPLZEeRWYa8KQ0+BUcZE7Zwefrhx4aXwWyrU
	bKQGgvv93BM7ID8h0EBZYqG9kQAQkFcgCpsSs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=vqbDF/139qSYfCIh+OHZnZfJmRCAfNa8udHTBhsZEhMNwZa4tFrJnA8nb6O1OHgaHn
	J7hb0kWxeye5LBQvvWTDIrH2ow4/ln72T2A0yv/EbKtu/6ZYqlaxPHWJFVnaGZyIXcMD
	Jh+CvwBMMh+fkyvgICX7DT6dl7vbSSysgotPk=
MIME-Version: 1.0
Received: by 10.220.108.205 with SMTP id g13mr1121935vcp.195.1273911069506; 
	Sat, 15 May 2010 01:11:09 -0700 (PDT)
Received: by 10.220.81.132 with HTTP; Sat, 15 May 2010 01:11:09 -0700 (PDT)
In-Reply-To: <20100515071117.GG21862@riva.ucam.org>
References: <AANLkTilXGzpim5IoA4zEsVH9BkTXw9ABllDOARPn5DAh@mail.gmail.com>
	<AANLkTimE2LigB9CGerONiqCWgF3yVpzQD0u-ZiQ53q3O@mail.gmail.com>
	<20100515071117.GG21862@riva.ucam.org>
Date: Sat, 15 May 2010 13:41:09 +0530
Message-ID: <AANLkTikj2muFAv0BtXdJI0OXarLAWrdxKgnPQGI4WleX@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 back to lilo ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 15 May 2010 08:11:13 -0000

On Sat, May 15, 2010 at 12:41 PM, Colin Watson <cjwatson@ubuntu.com> wrote:
> On Sat, May 15, 2010 at 08:02:22AM +0530, BVK Chaitanya wrote:
>> With GRUB2 that simplicity is not there anymore.
>
> Simplicity ... except when it broke. =A0Which it did, all the time. =A0Le=
t's
> not follow the model of those marker comments!
>

Given the GRUB script capabilities, we can get this simply by adding

include $prefix/custom.cfg

or similar to grub.cfg.



--=20
bvk.chaitanya

