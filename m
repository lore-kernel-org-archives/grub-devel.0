Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NId6b-0004U9-0E
	for mharc-grub-devel@gnu.org; Thu, 10 Dec 2009 02:06:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NId6Y-0004Tb-PE
	for grub-devel@gnu.org; Thu, 10 Dec 2009 02:06:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NId6Y-0004TO-6x
	for grub-devel@gnu.org; Thu, 10 Dec 2009 02:06:26 -0500
Received: from [199.232.76.173] (port=59249 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NId6Y-0004TL-2t
	for grub-devel@gnu.org; Thu, 10 Dec 2009 02:06:26 -0500
Received: from qw-out-1920.google.com ([74.125.92.145]:12784)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NId6X-0000t0-Mr
	for grub-devel@gnu.org; Thu, 10 Dec 2009 02:06:25 -0500
Received: by qw-out-1920.google.com with SMTP id 5so1092853qwc.32
	for <grub-devel@gnu.org>; Wed, 09 Dec 2009 23:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=zp0r38yASwxg5xWghyriQWKdIxWRnGIbXbksKGOkEhA=;
	b=SqOx4Z+NEB71Ud8m3NH8wcwrk384KmfFIG3mEe/tf8twjm+tB92PvKpHSFbKdC7G5t
	qgAW6gsYdqiTfb3rBlLQsaKLerU4H8/G50NflsG82YvE/Loeo5Dgcx/E+GTYLG1tltRp
	S3iceN1TthLZDTu1q7VQ8LxRnc1Jz3gBdHTcE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=Oxh4SAYZgstJp95+oB0pb1T5/I/wQPAC1aCddQN3p6lytmEKq49qaCKDRtLTweszuS
	/n9yEVHEa9XtER+fMU4iFL4r5FK1tJFFxyk07KPStvNgC6JeDgNnwDq+5L+ifZBP5XBW
	CqRHf4ppBlU73gOZN7W40uCGyfXCGp9bqhiJk=
MIME-Version: 1.0
Received: by 10.229.61.28 with SMTP id r28mr1989975qch.10.1260428784596; Wed, 
	09 Dec 2009 23:06:24 -0800 (PST)
In-Reply-To: <20091210010103.GC15546@thorin>
References: <20091207150831.GA8047@thorin> <4B201BC7.2050703@gmail.com>
	<20091209220351.GJ7093@thorin> <4B202212.2090201@gmail.com>
	<20091210010103.GC15546@thorin>
Date: Thu, 10 Dec 2009 12:36:24 +0530
Message-ID: <d019d53c0912092306i3ae430fbl8aee7120d05e2cb3@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: my plan for Multiboot 2
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 10 Dec 2009 07:06:27 -0000

I don't have much knowledge in multiboot yet, but this case comes to my mind:

Since GRUB2 is extensible (using modules), over time third party
modules would be developed and they may want to pass their own
parameters to kernels;  so we should provide some scheme to
differentiate standard (i.e, multiboot) parameters vs. non-standard
(i.e, third-party) parameters.



regards,
-- 
bvk.chaitanya


