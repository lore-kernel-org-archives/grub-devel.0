Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qjxma-0005Qt-Q2
	for mharc-grub-devel@gnu.org; Thu, 21 Jul 2011 14:15:36 -0400
Received: from eggs.gnu.org ([140.186.70.92]:54247)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1QjxmY-0005OG-Eb
	for grub-devel@gnu.org; Thu, 21 Jul 2011 14:15:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1QjxmX-0005zm-D4
	for grub-devel@gnu.org; Thu, 21 Jul 2011 14:15:34 -0400
Received: from mail-pz0-f49.google.com ([209.85.210.49]:42203)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1QjxmX-0005z7-8D
	for grub-devel@gnu.org; Thu, 21 Jul 2011 14:15:33 -0400
Received: by pzk33 with SMTP id 33so1957259pzk.8
	for <grub-devel@gnu.org>; Thu, 21 Jul 2011 11:15:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=iXgqD+NBsDFuR52gzzesm0rH6hsP67h2hdCYZeP3kws=;
	b=H+HJfAB5h9NI5M84/Q7oO8dU41R92XlrJdSECW1wI22S5dqaI2sA4jPY4e9yuJMjfT
	WIU6avgsepMTltB6p8UIdSKd6Q1yJgG/aXwyLWa1X1y45uXoC40kQnY+EovZYQthSu7Y
	/CIj6vcvRFl9XDC7sz5MAs89hiVg9IbjBpN/g=
Received: by 10.68.44.225 with SMTP id h1mr696203pbm.121.1311272131362; Thu,
	21 Jul 2011 11:15:31 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.68.54.4 with HTTP; Thu, 21 Jul 2011 11:15:11 -0700 (PDT)
In-Reply-To: <1311262376.97914.YahooMailNeo@web110303.mail.gq1.yahoo.com>
References: <1311186463.79814.YahooMailNeo@web110309.mail.gq1.yahoo.com>
	<CAHh2SOSsOmisj4Zvx-GPEM7ZC7NJ3NiS7Co1-zSc4xyTF3CqZQ@mail.gmail.com>
	<1311262376.97914.YahooMailNeo@web110303.mail.gq1.yahoo.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Thu, 21 Jul 2011 11:15:11 -0700
Message-ID: <CAHh2SOS=2JEVOS7fL2obV36tzRx2vuSajeV1nFXvrSA8C6hi7g@mail.gmail.com>
Subject: Re: Variable "chosen" not being set to the last entry booted
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.49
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
X-List-Received-Date: Thu, 21 Jul 2011 18:15:35 -0000

On Thu, Jul 21, 2011 at 8:32 AM, Roger Cruz <roger_r_cruz@yahoo.com> wrote:
> My bad.=A0 I also needed to put the quotes around this one for it to work
> properly
> set default=3D"${saved_entry}"
>
> Thanks for your help Jordan

You're welcome. In the future though please be sure not to use html
when sending email to technical mailing lists, and please also send
support requests to help-grub@gnu.org rather than grub-devel.

--=20
Jordan Uggla (Jordan_U on irc.freenode.net)

