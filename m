Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1laP-0002B9-Cl
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 15:48:05 -0400
Received: from [140.186.70.92] (port=33488 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1kkr-0002uV-6Y
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:54:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1kVh-0008DK-Qn
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:39:10 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:48398)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1kVh-0008DD-Hn
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:39:09 -0400
Received: by iwn33 with SMTP id 33so6444277iwn.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 11:39:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=ACZK5/posSMLmv201KN0GmBJZiQv7P6MTZkoXACoGHs=;
	b=HUihtQW1cNtvJqd7CPVl6F90At4ukjGq8ELVyCMLLU7oiW5F1z2XvJ+sGFxMsg0zRY
	PKfd36xFE+eQzgTCw4+7jdKizZkUporKMoDXixp1NPySacEtaurD1SoFsPMiZbxAeRht
	YKQHWA2AC4tSgtI5mr6KG1BbQN14Y2xowiyLE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=vHJr7LGuM7sdihUIN+7YZcR0mwDF6WbMgVl4QqcptGZ40HTWcdJEvt/wQ6SR8NVQrb
	ts7l2by3/XOtA/gCm5++W4JnpQSSN7p+1UnnWPh//pcmjYrETtpMfpScEvqBnN1ZAmG4
	AK08Zg3LfTqid3YNK78xtAA242/VwZ6nL8MuM=
MIME-Version: 1.0
Received: by 10.231.35.138 with SMTP id p10mr6127271ibd.33.1285958348743; Fri,
	01 Oct 2010 11:39:08 -0700 (PDT)
Received: by 10.231.183.75 with HTTP; Fri, 1 Oct 2010 11:39:08 -0700 (PDT)
In-Reply-To: <20101001111004.4890fb5a@svelte>
References: <920613.91908.qm@web24102.mail.ird.yahoo.com>
	<AANLkTikL-vzHE6vB1quTSpim+a0K_NRtd2S0ZWTgb7h_@mail.gmail.com>
	<20101001111004.4890fb5a@svelte>
Date: Fri, 1 Oct 2010 19:39:08 +0100
Message-ID: <AANLkTinemirN9D1F4DA9R2_SnkEAjEdxpSFOr0A5hXmW@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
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
X-List-Received-Date: Fri, 01 Oct 2010 19:48:03 -0000

On 1 October 2010 19:10, Colin D Bennett <colin@gibibit.com> wrote:
> On Fri, 1 Oct 2010 16:40:38 +0100
> Piscium <groknok@gmail.com> wrote:
>
>> On 1 October 2010 15:15, Tom Davies <tomdavies04@yahoo.co.uk> wrote:
>> > jpg compression does some horrible things to pictures especially if
>> > you try to resize after cropping or doing anythign to them really.
>> > Why not stay with png?
>>
>> That is a good point. And I might add that it takes only one minute to
>> convert a file from jpeg to png (manually).
>
> Well, converting from JPEG to PNG is really pointless since it won't
> improve quality at all--the details already lost in JPEG compression
> can't be recovered.

Well, yes. The point of converting is when grub2 for some reason
displays png well but cannot display jpeg - conversion then is a
workaround.

