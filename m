Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vv4qe-0005GC-MD
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 07:43:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60422)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vv4qb-0005Fc-K2
	for grub-devel@gnu.org; Mon, 23 Dec 2013 07:43:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vv4qa-0000FT-Dt
	for grub-devel@gnu.org; Mon, 23 Dec 2013 07:43:01 -0500
Received: from mail-wi0-x22e.google.com ([2a00:1450:400c:c05::22e]:36443)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vv4qa-0000FO-7A
	for grub-devel@gnu.org; Mon, 23 Dec 2013 07:43:00 -0500
Received: by mail-wi0-f174.google.com with SMTP id z2so10845659wiv.7
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 04:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=EmaMogxbhc48RZRfSKEnoPF/arvonq78gVPAe3mspuo=;
	b=s1WGqg4OyviW6iomkKqEytbr4DogTJaWeO7wf/fCCv34ZdmrXP6xb1w3Tuvbj2d1t4
	BkmzaZIaTrlXYq5IfZ8T6lH8rAlkZsppQCU242RoxnV7CSA+bQcxnEvpxwFWtzQdRC32
	HaPIJg3hOWylH9tz9VgNLdLhezbW4L4BfpeOBcuZi1mDJc/qZoLUczWf7t8Z+DqwHJet
	333FN0L9mCaw6XFNp8SsQchLraSIkX4cc1neH5MuV5NyVzkBhy6EBIl8lxz6nr4AJL0D
	9Eip5HYCp+Y86hiJrRQvsnNv8h8yo2tZ56KI4Uj4V8j6AnIIMB8YGiY2EOgeXno1Ok8D
	Kzqg==
MIME-Version: 1.0
X-Received: by 10.180.160.210 with SMTP id xm18mr18337253wib.45.1387802579383; 
	Mon, 23 Dec 2013 04:42:59 -0800 (PST)
Received: by 10.216.237.133 with HTTP; Mon, 23 Dec 2013 04:42:59 -0800 (PST)
Date: Mon, 23 Dec 2013 16:42:59 +0400
Message-ID: <CAA91j0Vot==0Sn9oiLWX7MHDKn28T5uOfVSK7t1iQHy+m247Zw@mail.gmail.com>
Subject: "Decompressor is too big" building i386-pc image on Cygwin
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22e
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
X-List-Received-Date: Mon, 23 Dec 2013 12:43:02 -0000

bor@server ~/grub-2.02~beta1
$ ./grub-mkimage -d grub-core -O i386-pc -o grub.img
./grub-mkimage: error: Decompressor is too big.

bor@server ~/grub-2.02~beta1
$ ls -l grub-core/*_decompress.img
-rwxr-xr-x 1 bor None 3604 Dec 23 15:53 grub-core/lzma_decompress.img

bor@server ~/grub-2.02~beta1
$

Well, 3604 is indeed more than size it checks (0x9000 - 0x8200 ==
3584). As I definitely can use beta1 on Linux for the same platform,
it looks like Cygwin related?

