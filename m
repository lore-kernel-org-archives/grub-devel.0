Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vkyyw-0003Rr-EH
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2013 11:25:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vkyyo-0003PJ-1J
	for grub-devel@gnu.org; Mon, 25 Nov 2013 11:25:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vkyyh-0001ew-Fx
	for grub-devel@gnu.org; Mon, 25 Nov 2013 11:25:45 -0500
Received: from mail-qe0-x22e.google.com ([2607:f8b0:400d:c02::22e]:51360)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1Vkyyh-0001eq-Ba
	for grub-devel@gnu.org; Mon, 25 Nov 2013 11:25:39 -0500
Received: by mail-qe0-f46.google.com with SMTP id a11so4165094qen.33
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 08:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=3lYJ/oYxTICmOq9pwfrxcVIYQM4xl/BI371ZoaKdHGk=;
	b=TNLhmLIVsatDjdqvsW0jLSAnYfPqkyJt4WfAw5NNeH1d9FxGKrGLrjkCfmvlnJXsjz
	nn5Y/ZYDaCoeg5Iyx/lQS/pdeELBMfnt4QuXq7ZeGMpb+qmv4NkcGdM92RPQ4unLBcmo
	ISYFODzavaZoH4rdkIOVZDWAdIiQ6UI+u6cIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=3lYJ/oYxTICmOq9pwfrxcVIYQM4xl/BI371ZoaKdHGk=;
	b=YPf7vyD3v3EHnkv4SAoVZSBn/duUKk4grOWM91NTwPkRSBFawwTH0qNVvBX2iVd1TU
	qUNp+OU1BcVvhlfsgUS89FUmyysC3pbH4XLvBt0jkVYdXdm3wDY7DgwAI2gUiJdceGQU
	u8nk46hQIWLgAbs+bbndQTjaT7o0X5uH0Ht2t3oZtHzG1AyqQ97aSF23CwOTnNxuVOsP
	b2npeQ1kSB/vC1RJ7Nu2T2VFcvtrEdMffz35rIZ1QTxo0j5ncZNHv7zj1ZjOBbQOPAnt
	CtzsNs8Q96t7w8HxJa2F4TsE2Nwz+uCB64rA/eYYi7z4QsYPNmis59TjkUdEk7lRt5X4
	tKeg==
X-Gm-Message-State: ALoCoQlfuQhEiIIfUzrUns7l0orW9Bp0YSCQdzExBXzQ9GeZXmxsBpV8LAX4gTHlUrCwZfNkgWtz
MIME-Version: 1.0
X-Received: by 10.224.165.133 with SMTP id i5mr47831693qay.11.1385396738335;
	Mon, 25 Nov 2013 08:25:38 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Mon, 25 Nov 2013 08:25:38 -0800 (PST)
X-Originating-IP: [83.66.213.156]
In-Reply-To: <CAPSTskt19WDELzTM230a2-JWJQycKPTWgag4UqJEckzvZ6vFLA@mail.gmail.com>
References: <CAPSTskt19WDELzTM230a2-JWJQycKPTWgag4UqJEckzvZ6vFLA@mail.gmail.com>
Date: Mon, 25 Nov 2013 18:25:38 +0200
X-Google-Sender-Auth: 3Q9gNM9dlXZlLnZE3LWJe3i2oS0
Message-ID: <CAPSTskuBvdaVH=WPHcaKLTC_9czPk4hxEwvo_ETahJ8i-SePvQ@mail.gmail.com>
Subject: Re: Configure grub for pxe boot and nfs-mounted root
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::22e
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
X-List-Received-Date: Mon, 25 Nov 2013 16:25:52 -0000

#  grub-mknetdir -v  => no output
dmesg shows nothing

ls -la /usr/local/bin/grub-mknetdir
-rwxr-xr-x  1 root  wheel  444009 Nov 24 17:53 grub-mknetdir*

