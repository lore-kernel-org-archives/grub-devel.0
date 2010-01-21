Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXwwy-0008DT-HW
	for mharc-grub-devel@gnu.org; Thu, 21 Jan 2010 08:19:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXwww-0008C8-4P
	for grub-devel@gnu.org; Thu, 21 Jan 2010 08:19:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXwwv-0008Be-N9
	for grub-devel@gnu.org; Thu, 21 Jan 2010 08:19:49 -0500
Received: from [199.232.76.173] (port=43580 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXwwv-0008BU-Dv
	for grub-devel@gnu.org; Thu, 21 Jan 2010 08:19:49 -0500
Received: from ey-out-1920.google.com ([74.125.78.149]:54206)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <evgenyz@gmail.com>) id 1NXwwu-0000EB-To
	for grub-devel@gnu.org; Thu, 21 Jan 2010 08:19:49 -0500
Received: by ey-out-1920.google.com with SMTP id 26so13834eyw.34
	for <grub-devel@gnu.org>; Thu, 21 Jan 2010 05:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=TZsgyIr+I330kKjxM58KuUT6MGoqV5UqWef4zNy3AGk=;
	b=t7YF728Dt1fjiQUtMi/F92eODRn0rOhy5r7OMUBvZT7uWBWp6K7OHBN0zehtF3m12M
	qjCuaXue7YmKOgLIsXI7cnYzuGRykvuvoGyoa/ZmTc+K2S/VS/XHIzkZ21xatm0gZkbv
	MjdfYah+Ktxs4NSoi7X8HtAf8aiCvNK34u3rQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=syR/JzzAVziRoT/hTNpMRgJruJbAo4UKNms0fc+lxVAxICJw/RCnSrFp1y0jNgH3Ez
	K5SPwRGe8n4fzsK/NHqH3judiK1mST9RhICvP6GHdyT2OQv5THA8/5l7v16oL0vfXNnf
	zNp4/REsr8bz9qXykHyXNRO2IqaQb7j73REM4=
MIME-Version: 1.0
Received: by 10.216.87.134 with SMTP id y6mr533428wee.20.1264079987377; Thu, 
	21 Jan 2010 05:19:47 -0800 (PST)
Date: Thu, 21 Jan 2010 19:19:47 +0600
Message-ID: <dd80fa511001210519t1a866220v7eb909868ae0cda7@mail.gmail.com>
From: Evgeny K <evgenyz@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub-mkfont and DejaVu font problems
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
X-List-Received-Date: Thu, 21 Jan 2010 13:19:50 -0000

Hello!

I'm currently developing a path to font functionality of grub2. Anti-aliased
fonts (currently 8 bit AA, but probably sub-pixel AA for LCD too).

There is one problem with DejaVuSansMono*.ttf fonts. When I'm trying
to render glyphs with grub-mkfont's way, all of the glyphs are rendered
with baseline in the middle so glyph sticks to the top of the bitmap.

While "grub-mkfont -v -v" still able to show complete glyph (i.e. glyph
image is not truncated) in the grub menu glyphs overlaps.

FreeSans*.ttf (as example) does not have such problem.

Does anybody know what the problem with DejaVu family might be?

Best regards, Evgeny.


