Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGDuz-00012i-5V
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 11:16:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGDun-00010z-0a
	for grub-devel@gnu.org; Mon, 15 Jun 2009 11:16:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGDug-0000zH-5F
	for grub-devel@gnu.org; Mon, 15 Jun 2009 11:16:02 -0400
Received: from [199.232.76.173] (port=34258 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGDue-0000ys-6I
	for grub-devel@gnu.org; Mon, 15 Jun 2009 11:15:56 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:57138)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MGDud-0007XL-Hg
	for grub-devel@gnu.org; Mon, 15 Jun 2009 11:15:55 -0400
Received: by bwz12 with SMTP id 12so634972bwz.42
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 08:15:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=UMfSvaTaAB7Pc16MG5bxciCE1H8XPzo/EYsOkWhmiJ0=;
	b=s/WAsBpH4a/NvOfqBvjzw4vjea05n1rn6sncZNHH9l8Y2ObcjBMbtAxgC+94pri/If
	Rlv9jmzVbP+u+2TGjBV3RvcE/AcpiACxd7RdEW/8J2HYaXh76+OEcF5iQjsu5rpoDPWE
	8bt5kop86vq7YXgzVwnqgiSvot3GctgGeUovE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Ydu9Q+3/igbbjT9abMOf+ERs/TIHxf2Ewz7IyZNe14HW9JlBJH5K0nTpOEKQPTjJKd
	exwxLaCjZSKKbo9MrNLPXrVHAxJ7CBgMDaiiVP22QKzz8MC6bgZwul4XOk5zcDpqVJbb
	KKj8a3j3403VfXSL3fD5XjYVRnr5SU4FqC/aA=
MIME-Version: 1.0
Received: by 10.204.62.133 with SMTP id x5mr7194685bkh.60.1245078947728; Mon, 
	15 Jun 2009 08:15:47 -0700 (PDT)
Date: Mon, 15 Jun 2009 17:15:43 +0200
Message-ID: <d7ead6de0906150815x46498574r6db67a3f96d97908@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [WIP PATCH 1/2] Split framebuffer from vbe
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
X-List-Received-Date: Mon, 15 Jun 2009 15:16:07 -0000

Hello. Here is my first attempt on splitting video_fb.mod from
vbe.mod. The idea was to make framebuffer code work with render_target
without knowing what the real video mode is and let video-card
specific code bother with things like double buffering and
modesetting. Two loader: linux and xnu have to pass framebuffer
address to their payload this is however problematic because in case
of double buffering framebuffer address may change. The only idea of
clean interface I see would be a function like
grub_video_get_framebuffer_info_and_fini
which will terminate the video driver thus ensuring that video mode
(including framebuffer address) won't change. Does anyone has a better
idea?

-- 
Regards
Vladimir 'phcoder' Serbinenko


