Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lw2C0-0007lI-2l
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 18:42:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lw2Bx-0007jm-O0
	for grub-devel@gnu.org; Mon, 20 Apr 2009 18:42:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lw2Bx-0007jO-AC
	for grub-devel@gnu.org; Mon, 20 Apr 2009 18:42:21 -0400
Received: from [199.232.76.173] (port=35657 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lw2Bx-0007jK-1d
	for grub-devel@gnu.org; Mon, 20 Apr 2009 18:42:21 -0400
Received: from ey-out-1920.google.com ([74.125.78.149]:59430)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Lw2Bw-0002XQ-Gw
	for grub-devel@gnu.org; Mon, 20 Apr 2009 18:42:20 -0400
Received: by ey-out-1920.google.com with SMTP id 13so371793eye.24
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 15:42:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:cc:content-type;
	bh=KF4Qrd9GCet1hEfIIIOltSb0UuDRa/xHmgzpdgs7KW4=;
	b=C7qumoQI/rmo9Q8TN9mkktNiuAIbJpRmU7S9Uk2UX2S9+7qVUEb6s7dq9d3HEBXaz6
	jTuO6j6tGZdM/FwDc6lw8BdscRkcoKHSE2Gsi6RacNrwvZaO4rlJ6PQBfRcLLA5I299t
	TNsMN7+PZ7badDkg3R0nVTUlEVD3a9oUle+Q8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:cc:content-type;
	b=XGyQnZJCVeO8K5v4VTcRDPVOLqhHYPGjiTA6XR7pkB+WHVOb0+lyUaAcchodHYToYg
	ftjbLOG+JHyjKMJbiQ5d9Z4F8KK1F4tsmLEhUBgAwrbPZgayhsbP0r1sbvVHvWDWCtH5
	3VfXM1Y1UiWIwUYVBwcmgaG2wOpSMmhc5FeYI=
MIME-Version: 1.0
Received: by 10.210.58.17 with SMTP id g17mr6341943eba.47.1240267339244; Mon, 
	20 Apr 2009 15:42:19 -0700 (PDT)
Date: Tue, 21 Apr 2009 00:42:19 +0200
Message-ID: <d7ead6de0904201542v694557d0kdb0931949bf3ef2c@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c0eca2ea6910468043e7b
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Framebuffer/vbe separation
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
X-List-Received-Date: Mon, 20 Apr 2009 22:42:22 -0000

--0015174c0eca2ea6910468043e7b
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello, currently vbe module contains all the framebuffer functions which are
actually adapter-independent and I think more adapters can be implementing
by providing a function which sets mode and framebuffer. Additionally it
provides an interface to retrieve framebuffer address for loaders: check
that current mode is framebuffer based and if it is, take the address. May I
do it that way?

Regards
Vladimir 'phcoder' Serbinenko

--0015174c0eca2ea6910468043e7b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hello, currently vbe module contains all the framebuffer functions which ar=
e actually adapter-independent and I think more adapters can be implementin=
g by providing a function which sets mode and framebuffer. Additionally it =
provides an interface to retrieve framebuffer address for loaders: check th=
at current mode is framebuffer based and if it is, take the address. May I =
do it that way?<br>
<br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br>

--0015174c0eca2ea6910468043e7b--


