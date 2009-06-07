Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDOtC-0004OQ-4u
	for mharc-grub-devel@gnu.org; Sun, 07 Jun 2009 16:22:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDOtA-0004N0-By
	for grub-devel@gnu.org; Sun, 07 Jun 2009 16:22:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDOt5-0004MB-KX
	for grub-devel@gnu.org; Sun, 07 Jun 2009 16:22:43 -0400
Received: from [199.232.76.173] (port=43092 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDOt5-0004M7-EW
	for grub-devel@gnu.org; Sun, 07 Jun 2009 16:22:39 -0400
Received: from mail-ew0-f210.google.com ([209.85.219.210]:47218)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <oliver.henshaw@gmail.com>) id 1MDOt5-0005XD-6W
	for grub-devel@gnu.org; Sun, 07 Jun 2009 16:22:39 -0400
Received: by ewy6 with SMTP id 6so5632950ewy.42
	for <grub-devel@gnu.org>; Sun, 07 Jun 2009 13:22:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=uX/iQx8tuKA76NwGch7X9Z5wPIlO3xPRHGYrpBSEe8A=;
	b=WOsrz0BCKi1b37tb6Y/vutPEpu48vweMCbOUYg29Uv0Uj/cNVJlvoYEy8745oFxmx2
	kLqilbl3pIa3cguJGVOPUOq4ypTXIu8F9nSRxxHiqi2+2phq5BN8Nz/vqfztRssrQ66L
	RurCjqs31+hDleUZFahSntvfvZcbkiptX+3bI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=iqG3y2k7ooelAkZLpFbZDRXUxvAo4f/hUgmpxde7OieqaV6cR/oxmNap2fENC8i+bf
	3ldUl+tmpM4yRkQrW5hm6qTnLUQw5QFujRC/wOoarJ2gEt7WzD8s6OogNkfd58kNGd+v
	7fMtom0I1i3UxtlSxbUjx6ErupCNQQX7rxb5U=
MIME-Version: 1.0
Received: by 10.216.70.135 with SMTP id p7mr2023299wed.138.1244406157199; Sun, 
	07 Jun 2009 13:22:37 -0700 (PDT)
In-Reply-To: <1244401853.27559.25.camel@mj>
References: <6d6c12960906071203r6e4a5dfek9a9da7522feaab4e@mail.gmail.com>
	<1244401853.27559.25.camel@mj>
Date: Sun, 7 Jun 2009 21:22:37 +0100
Message-ID: <6d6c12960906071322s7db56a0na859eef2f6c6111b@mail.gmail.com>
From: Oliver Henshaw <oliver.henshaw@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: insmod uhci causes computer to reset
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
X-List-Received-Date: Sun, 07 Jun 2009 20:22:44 -0000

2009/6/7 Pavel Roskin <proski@gnu.org>:
> Maybe the crash is in usb_keyboard?
I don't think that can be it. AFAICS usb_keyboard would only be called
if I manually loaded the model. And I've never done that.


