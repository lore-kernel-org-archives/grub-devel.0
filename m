Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Q9ZOj-0002nO-9q
	for mharc-grub-devel@gnu.org; Tue, 12 Apr 2011 04:56:33 -0400
Received: from eggs.gnu.org ([140.186.70.92]:53127)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q9ZOh-0002n1-Av
	for grub-devel@gnu.org; Tue, 12 Apr 2011 04:56:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q9ZOg-0003KS-4l
	for grub-devel@gnu.org; Tue, 12 Apr 2011 04:56:31 -0400
Received: from mail-yi0-f41.google.com ([209.85.218.41]:50210)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nareshgbhat@gmail.com>) id 1Q9ZOg-0003KN-2K
	for grub-devel@gnu.org; Tue, 12 Apr 2011 04:56:30 -0400
Received: by yib18 with SMTP id 18so3126766yib.0
	for <grub-devel@gnu.org>; Tue, 12 Apr 2011 01:56:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to:cc
	:content-type; bh=zlQ9vBkNt4WD1sO4xu2hcBRv33HAxIaJ6dWWgDLzvq8=;
	b=ghaIaFC0KKzXw672pdWQd+nGzFLQwRGp4kc7OiP/aJNF2cWbjKWoeRpVnYJu3lYB9u
	4nOPd90Ka0ts92HFxgG4bsOMBcFkCgf4CIC8INBtbQZjqx+X9J5/pQPR9oUVz9r0dh6s
	/YDkz6xolkU1vqLfOReoePP1zzNALKM1jZnq4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:cc:content-type;
	b=g8rvz2ZvGr1Ih4oqhfGhWaqJPE4EHI+8ofrNAwNKUoH0DifXNeHhu8S6uGQO7oUsVr
	wCMZW6lVpr0v4qwWHa0f1VY+i55ObMYQBX3/3N9NAJadUy7DuLzGxtwHcotZCi7fnT1p
	x8Rf8l0McE4fGDj/8CidSRdNmC/bgGyyYO2sQ=
MIME-Version: 1.0
Received: by 10.150.170.19 with SMTP id s19mr551075ybe.67.1302598588930; Tue,
	12 Apr 2011 01:56:28 -0700 (PDT)
Received: by 10.151.38.14 with HTTP; Tue, 12 Apr 2011 01:56:28 -0700 (PDT)
Date: Tue, 12 Apr 2011 14:26:28 +0530
Message-ID: <BANLkTikbHARwjvxQr1PFntt1F6cFf6-ukg@mail.gmail.com>
Subject: GRUB error "Cannot allocate protected mode pages"
From: Naresh Bhat <nareshgbhat@gmail.com>
To: =?ISO-8859-7?Q?Vladimir_=27=F6=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.218.41
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 Apr 2011 08:56:32 -0000

Hi Vladimir,

I was going through the discussion for the below error and I found
your comment http://www.mail-archive.com/grub-devel@gnu.org/msg15357.html

"error: Cannot allocate protected mode pages."

Can you please give me the link to the patch which resolves the issue
? Is it available in the following git tree
http://git.felk.cvut.cz/pub/git?p=grub2.git;a=shortlog ? If so please
let me know which is that patch

-- Thanks and Regards
"For things to change, we must change"
-Naresh Bhat

