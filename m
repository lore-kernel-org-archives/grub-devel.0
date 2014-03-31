Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WUlBj-0002RP-72
	for mharc-grub-devel@gnu.org; Mon, 31 Mar 2014 19:00:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43828)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tomcecf@gmail.com>) id 1WUlBh-0002Pm-5y
	for grub-devel@gnu.org; Mon, 31 Mar 2014 19:00:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <tomcecf@gmail.com>) id 1WUlBf-0005Nl-PX
	for grub-devel@gnu.org; Mon, 31 Mar 2014 19:00:17 -0400
Received: from mail-wg0-x22e.google.com ([2a00:1450:400c:c00::22e]:48833)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <tomcecf@gmail.com>) id 1WUlBf-0005Nh-IL
	for grub-devel@gnu.org; Mon, 31 Mar 2014 19:00:15 -0400
Received: by mail-wg0-f46.google.com with SMTP id b13so6666713wgh.29
	for <grub-devel@gnu.org>; Mon, 31 Mar 2014 16:00:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:date:message-id:subject:from:to:content-type;
	bh=g7LbxRCFOSp0qDjAzqQotFkd6xhtHckMRnoLWvyMw0M=;
	b=fpK0fOQBjg2WAfAnkv6lF4ailKGl2ChMEEzPZIf49U+FpjQd3l6oasNHPmu+eYRIbD
	pbwRzH05GmlFfv3LzwDxYWKj0Drj1TI53X6VXgB5xzZ3aSo+0TCm3ywbYTRa7d8H4yNt
	hakVHoQijWNuEXJFF5p2pzKvEE207jbJidSsUfpyu4K3eGeDkc+pmv64eg/oEQu5xbG7
	S2sJzNczBjkvoC0krusSL18dtxrL3Wx5+u10gXuSgnXrXtjDtDSxMxae/Ti/WVWTRNJC
	YymiRkcSspIEZXabbWhZJufcQSba7Y277eauNYuu8khZ6Jz29lQmLh+D9s1BTzltmsZu
	BPSA==
MIME-Version: 1.0
X-Received: by 10.194.76.10 with SMTP id g10mr8100167wjw.67.1396306814649;
	Mon, 31 Mar 2014 16:00:14 -0700 (PDT)
Sender: tomcecf@gmail.com
Received: by 10.217.80.68 with HTTP; Mon, 31 Mar 2014 16:00:14 -0700 (PDT)
Date: Tue, 1 Apr 2014 00:00:14 +0100
X-Google-Sender-Auth: WglySyIzOccnLL6SIEDehgaZGjI
Message-ID: <CAMzboNoVh_aOCzSZ4w7xj9_KmTADHuf8z+=ha7m5C-6pNG8KQA@mail.gmail.com>
Subject: Gamepad support, recognition and use as alternative to keyboard
From: Tom Davies <tomdavies04@yahoo.co.uk>
To: grub-devel@gnu.org, Robert <robert.mccrory@okstate.edu>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22e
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
X-List-Received-Date: Mon, 31 Mar 2014 23:00:18 -0000

Hi :)
Gamepad support for systems with neither mouse nor keyboard.

Should this be posted as a "feature request" / "wish-list" item using
the bug-report system?  Should we just put a tag in square brackets in
the subject-line, such as [feature-request]?

The users-support mailing list recently received a post from someone
asking how to set-up grub to work on a system that doesn't have a
keyboard and mouse.  It's a gaming machine that might even find it
difficult or impossible to add a mouse or keyboard.  Also with the
rise of Steam OS it might be that more people start needing Grub on
gaming devices.  Is there already an alternative multi-boot
boot-loader for them?  Is it likely to be difficult to get Grub2 to
detect such an unusual device?  Each game-pad seems very different to
me so i wondered if that might be a factor?


My response was to just tell the original poster to post a bug-report
about it and look for another way of doing this in the shorter-term
but a couple of us are interested in knowing if that was good advice.
Regards from
Tom :)

