Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtU5R-0005V2-Ct
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 19:29:53 -0400
Received: from [140.186.70.92] (port=36590 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtU5O-0005Hq-GE
	for grub-devel@gnu.org; Wed, 08 Sep 2010 19:29:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OtTwX-0006Pq-FG
	for grub-devel@gnu.org; Wed, 08 Sep 2010 19:20:42 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:65453)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <rmh.aybabtu@gmail.com>) id 1OtTwX-0006Ph-Ay
	for grub-devel@gnu.org; Wed, 08 Sep 2010 19:20:41 -0400
Received: by iwn33 with SMTP id 33so655578iwn.0
	for <grub-devel@gnu.org>; Wed, 08 Sep 2010 16:20:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=NTSYHLEAoq74unt4q8LYoamXzGho2Vige53Relj3O8A=;
	b=C7oKpg5cIbIyoK+RZI1GEt6pFqSkz6quudDpc95aPGDYnlf6pSlNowIg03+wryXCJM
	SXnG0sshABq595/Q0qNjvZER9Ki5hQqBsA4iKER0zZm3QARvOlrGNaDaisl+rQCXivJf
	WZsVByXcE4ZK7VW8l7mi4HsAk67q2qc05CKaE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=gVnhk2DP78g3aWoVNzo+SDc8oyxUpQnXHcpNMKkpmPbMIvP0eRoCA5YIcwpVLflwpO
	mR2iJWSAXEmQNj/wivexsa9zT/HCxmR+ITfH58FLaJzm78tFguLcHnRIo8M/Wr/fF/Vs
	it9m5lZ8UgRxrkjVvBJjPoJ8GyzxnRWzbifjA=
MIME-Version: 1.0
Received: by 10.231.36.202 with SMTP id u10mr5132668ibd.64.1283988040360; Wed,
	08 Sep 2010 16:20:40 -0700 (PDT)
Sender: rmh.aybabtu@gmail.com
Received: by 10.231.181.86 with HTTP; Wed, 8 Sep 2010 16:20:40 -0700 (PDT)
Date: Thu, 9 Sep 2010 01:20:40 +0200
X-Google-Sender-Auth: KvcqwlagptPxgC9muPLs7rAupWs
Message-ID: <AANLkTim+rNts0NA=wETVz1V5WhpYoNrnwD-DeDttUWY+@mail.gmail.com>
From: Robert Millan <rmh@gnu.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: gazillon of double-free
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
X-List-Received-Date: Wed, 08 Sep 2010 23:29:51 -0000

It seems we have a ton of double-free bugs in label() and
uuid() routines.

Take for example grub_ext2_label():

  data = grub_ext2_mount (disk);
  if (data)
    *label = grub_strndup (data->sblock.volume_name, 14);
  else
    *label = NULL;
  grub_free (data);

If grub_ext2_mount fails, data is not allocated but we free it anyway.

Or perhaps I'm missing something? (it's late here, I need some sleep)

-- 
Robert Millan

