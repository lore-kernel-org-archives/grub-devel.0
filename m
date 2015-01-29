Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YGlGM-0002ob-DT
	for mharc-grub-devel@gnu.org; Thu, 29 Jan 2015 04:19:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41061)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YGlGK-0002oT-4h
	for grub-devel@gnu.org; Thu, 29 Jan 2015 04:19:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YGlGJ-0008Fd-Dy
	for grub-devel@gnu.org; Thu, 29 Jan 2015 04:19:44 -0500
Received: from mail-qg0-x236.google.com ([2607:f8b0:400d:c04::236]:52427)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YGlGJ-0008Df-AU
	for grub-devel@gnu.org; Thu, 29 Jan 2015 04:19:43 -0500
Received: by mail-qg0-f54.google.com with SMTP id q108so25492305qgd.13
	for <grub-devel@gnu.org>; Thu, 29 Jan 2015 01:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=zAC4yD3G9NrKb3cAGnMyFGFmkgAoidp0cLV3G/oisuM=;
	b=Mj3QdH10EI5BPFtoOD8L0XY1Ulti1ATWBwEcH9XAhG/1TMssW/wGl9S/b5f+26HEl9
	eTzb5Kzf6BZQbCoM4YHkjjGdme2aF40S1A4FhnoovIp36AdljImzkGF1wPUyyA0dX49o
	9tpQxw9c6nIIzCuc3B3ORo8NXSFx7/AkPC+oiUqYzr/aCEzzrrB0aAJFEFVdsKzJ1I0a
	4wRaESssZmU6FAoxj+LmWNwAZ/N5hpT5VwjST3lXaW/U/5ayNtx0bdxAmV2SgYwf4OZX
	C31HS2T+w1Hx7pg3gi4dugHndp5tAcXWk9XP7/sPsQ3Q/Utruuge6QHzn8YW++vnYavD
	S0+A==
MIME-Version: 1.0
X-Received: by 10.140.95.179 with SMTP id i48mr3160321qge.4.1422523182834;
	Thu, 29 Jan 2015 01:19:42 -0800 (PST)
Received: by 10.140.142.206 with HTTP; Thu, 29 Jan 2015 01:19:42 -0800 (PST)
Date: Thu, 29 Jan 2015 12:19:42 +0300
Message-ID: <CAA91j0X_WEXP8iN+iiizwdyijyvudw9M1E=sGm5v2V3-+Ct+0A@mail.gmail.com>
Subject: test command and signature checks
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c04::236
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
X-List-Received-Date: Thu, 29 Jan 2015 09:19:45 -0000

What sematic of file tests should be? I think they should just test
file existence; this already happens for compressed files that checks
that on-disk file size, not uncompressed. I think same should apply to
signature checks.

May be file checks should simply disable all filters unconditionally
to become more lightweight.

