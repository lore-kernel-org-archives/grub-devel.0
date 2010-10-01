Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1hj0-0000yX-Qq
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 11:40:42 -0400
Received: from [140.186.70.92] (port=42794 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1hiy-0000yM-5v
	for grub-devel@gnu.org; Fri, 01 Oct 2010 11:40:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1hix-0007nA-5s
	for grub-devel@gnu.org; Fri, 01 Oct 2010 11:40:40 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:34456)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1hix-0007n6-06
	for grub-devel@gnu.org; Fri, 01 Oct 2010 11:40:39 -0400
Received: by iwn33 with SMTP id 33so6174482iwn.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 08:40:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=TUkUzAy5/Pm0CClYfPXF4wWqpDFD43B3HKZUIjzjlqg=;
	b=sFmCOCaAkdSfO/NVp+PYZca1uGYA1AHJZCwH5FMtZL6zo9zjUaSGadP6rrkWXylZRE
	8eTZNYr4udYgGvE9AY/lIsluo3ks323dqLefLbhKOnCUgkH1UgMdKBjVIwZVT78mKgJ8
	4gN6d/dPHV0xPfZt35f2ZYBmzonsZPuAWaOoA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=GcQ7RoOI7LePAqIdQskd8p3yybhbcz37boWpEPEyUg3i0pA+tnsmVJwTzZRUiNZh0V
	TUp4fY6/Aiy2JJ85jvkg6C0D86oNsz6jedahi13Ia+tPD9JrOrQp8/xC5fYGaaCKnNV/
	l9NVV1SS5K84bgaSWMPjDe/smglJusRjqKYn4=
MIME-Version: 1.0
Received: by 10.231.33.137 with SMTP id h9mr5782754ibd.91.1285947638244; Fri,
	01 Oct 2010 08:40:38 -0700 (PDT)
Received: by 10.231.183.75 with HTTP; Fri, 1 Oct 2010 08:40:38 -0700 (PDT)
In-Reply-To: <920613.91908.qm@web24102.mail.ird.yahoo.com>
References: <920613.91908.qm@web24102.mail.ird.yahoo.com>
Date: Fri, 1 Oct 2010 16:40:38 +0100
Message-ID: <AANLkTikL-vzHE6vB1quTSpim+a0K_NRtd2S0ZWTgb7h_@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: jpeg image does not show in background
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
X-List-Received-Date: Fri, 01 Oct 2010 15:40:41 -0000

On 1 October 2010 15:15, Tom Davies <tomdavies04@yahoo.co.uk> wrote:
> jpg compression does some horrible things to pictures especially if you t=
ry
> to resize after cropping or doing anythign to them really.=A0 Why not sta=
y
> with png?

That is a good point. And I might add that it takes only one minute to
convert a file from jpeg to png (manually).

OTOH if someone is looking for a background on the net, there are far
more jpegs than pngs available. And jpeg is supposed to work with
grub2. And today I have some free time or I would not be playing with
grub2!

