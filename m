Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1eRa-00011w-25
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 08:10:30 -0400
Received: from [140.186.70.92] (port=46495 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1eRW-00010s-DO
	for grub-devel@gnu.org; Fri, 01 Oct 2010 08:10:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1eRV-0006ED-2R
	for grub-devel@gnu.org; Fri, 01 Oct 2010 08:10:26 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:65098)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1eRU-0006Dv-So
	for grub-devel@gnu.org; Fri, 01 Oct 2010 08:10:24 -0400
Received: by iwn33 with SMTP id 33so5827962iwn.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 05:10:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=KtHl0Si/Umb4IXiaVI2wXtXh0XDIvsrBChDxqjMCUfY=;
	b=nJT0AQB/CMcuALavJTPj7faQ3pmGHDfFuhG9OBbY8l/PQGW6G42BONexqjjzAxVXMa
	c+ZgOlFYbHxZ1b3xPv+E+aDL+cuHwWP3qaS0nw1Lx4heepoG3eY+zwzWY0dpYJ8DEc++
	OF8INzShHnzp8CV5tyN6JWXb9Eu0Jfz4PK194=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=N/ssKbdxxiw3n8nmwt2r+KOx+zi7Z3tO8k8bp1yQIHgHc50EhpPVxyOvu8huGVVXxi
	HmBzmJB/IBrKKLrZ9l3byT/5vvMxCMv+PYBUETZcTBFoJ60FjW8V3t+021sEs7BTsDba
	cch+mFllFZ25X+M6etCXsP1yTWet9RTYzVbpI=
MIME-Version: 1.0
Received: by 10.231.160.77 with SMTP id m13mr5590628ibx.22.1285935023559; Fri,
	01 Oct 2010 05:10:23 -0700 (PDT)
Received: by 10.231.183.75 with HTTP; Fri, 1 Oct 2010 05:10:23 -0700 (PDT)
Date: Fri, 1 Oct 2010 13:10:23 +0100
Message-ID: <AANLkTinujimneCJbqm_zC_hY0wctJQZzF9BNigPybNfR@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: jpeg image does not show in background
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
X-List-Received-Date: Fri, 01 Oct 2010 12:10:28 -0000

I got a jpeg image from the net, set it as background, and it was not
shown. I converted it to png and the png was shown fine. I am trying
to find why jpeg background is not working (I do have insmod jpeg and
insmod png).

Googling I found this ubuntu bug that includes a patch:
https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/541670

The author welcomes pushing upstream, but as the bug is not even
assigned, I assume that never happened (I searched this list archives
for "huffman" and there was no recent message).

I know nothing about jpeg. My question is if there are known
limitations on the types of jpeg file that can be read by grub2, and
if so, what they are. I am using v. 1.98.

