Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OnbVX-0006z8-Vg
	for mharc-grub-devel@gnu.org; Mon, 23 Aug 2010 14:12:32 -0400
Received: from [140.186.70.92] (port=60669 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OnbVU-0006xL-D1
	for grub-devel@gnu.org; Mon, 23 Aug 2010 14:12:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OnbVT-0004Ky-EE
	for grub-devel@gnu.org; Mon, 23 Aug 2010 14:12:28 -0400
Received: from mail-yx0-f169.google.com ([209.85.213.169]:45447)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1OnbVT-0004Ks-By
	for grub-devel@gnu.org; Mon, 23 Aug 2010 14:12:27 -0400
Received: by yxs7 with SMTP id 7so2766217yxs.0
	for <grub-devel@gnu.org>; Mon, 23 Aug 2010 11:12:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=GddUgdZ/nrl2ZMGTTWASjVvO+HBiaaMP3E8/lQ5xWPA=;
	b=xmtXJIoSua1qWvxFkVkOtZBnAA4Y1S043CoRjfEqJGQytcQwXQ8oO6GGKeDb+PWbBS
	FPB1v6CznrvV3FEAu/5ubzJXJ8KBrMq4lY2BXC/rIsV02Rqc4N94hU6KEMVTmtxuCIcM
	sBN0JgSx7RDh/wu1bD2+8iQJl8uNEWjcpeNRw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=I+O68o9xTX9pOMXjEz1CDH76O4wxQFGCJAHxK+lucY2Yo89kC/9FbFD+6mm7NvnXJB
	8Nz2KM2x7NcEqhrcD1ED/RDRFoGbD/GxivVGPRZqHqc2SFFBjxQ8r/VMBB68Cm3696Sw
	d4S4gUQ2fhZMMIEiJjXymDVlvVbYraSlpW3ig=
MIME-Version: 1.0
Received: by 10.213.29.144 with SMTP id q16mr3273916ebc.75.1282587145676; Mon,
	23 Aug 2010 11:12:25 -0700 (PDT)
Received: by 10.14.119.144 with HTTP; Mon, 23 Aug 2010 11:12:25 -0700 (PDT)
Date: Mon, 23 Aug 2010 23:42:25 +0530
Message-ID: <AANLkTimCPprbaKanqASNaU1k8oSO397zpODKdbZ0m9F_@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Automake build system merge into mainline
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
X-List-Received-Date: Mon, 23 Aug 2010 18:12:29 -0000

Hi,


At last, after more than 6 months of on-and-off development, I finally
managed to complete automake based build system for GRUB.  Its been
reviewed over IRC and is committed to mainline today.  Since we
decided to merge it into mainline directly, all feature branches and
personal development branches need to be updated by individual
developers.  My apologies for this, and it seems this task cannot be
avoided in any other way.

In addition to Automake, we now use GNU Autogen tool to create
automake snippets automatically from simple definition files, like
Makefile.util.def, grub-core/Makefile.core.def, etc.  This is
simplifies enabling or disabling modules based on platform
combinations a lot.  I would advise you to go through these *.def
files, to get an idea about their format.  If anything is not clear, i
will be very happy to clarify.




thanks,
-- 
bvk.chaitanya

