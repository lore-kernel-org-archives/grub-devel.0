Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KSeX3-0006oo-TX
	for mharc-grub-devel@gnu.org; Mon, 11 Aug 2008 17:02:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KSeX2-0006m4-Hv
	for grub-devel@gnu.org; Mon, 11 Aug 2008 17:02:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KSeX1-0006iR-2R
	for grub-devel@gnu.org; Mon, 11 Aug 2008 17:02:23 -0400
Received: from [199.232.76.173] (port=38138 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KSeX0-0006hq-IQ
	for grub-devel@gnu.org; Mon, 11 Aug 2008 17:02:22 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:19223)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KSeX0-0005lo-1g
	for grub-devel@gnu.org; Mon, 11 Aug 2008 17:02:22 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1056608tia.10
	for <grub-devel@gnu.org>; Mon, 11 Aug 2008 14:02:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type:content-transfer-encoding
	:content-disposition;
	bh=Vks28bMl249f7JP/dOybNs7bGpC6ntt0L/ZxGePsIBw=;
	b=m3B9SQH9zCflODKaBz+G3AaUo5eFknAZ0AudhKSNvPnKrm39XmH5aMXb4scuiQvAZw
	fE4dsyWI+afs+F/kZhJyWs7HyNLPMgLd/dmiPgMvs9YiWE0w1a7H2RH+w7Qggy+d/Ica
	d6H7tT5GmwlJYh8xdu7/+bxWwLAsO+s6mRc/o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type
	:content-transfer-encoding:content-disposition;
	b=bd/2SIBHvHQSGAtTzwBmzxTkBWNH50331kqfbHIy58cyZEmoBxOBBjZrC0xvtWAfs5
	cdlNNErUGlKjhG35GLQxBbJaZPaajxczuSMcW6ylm+P5y2fL0OZFkxVLO1DoRYSqAsNb
	wGX7Tda/PeSjp+Kx+wq4eJVCOelzVH2Rm8b64=
Received: by 10.110.84.2 with SMTP id h2mr6265334tib.7.1218488539770;
	Mon, 11 Aug 2008 14:02:19 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 11 Aug 2008 14:02:19 -0700 (PDT)
Message-ID: <ca0f59980808111402g55db52b7me1e8c4c01af9297d@mail.gmail.com>
Date: Tue, 12 Aug 2008 05:02:19 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Idea: use menu hook to implement the savedefault command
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
X-List-Received-Date: Mon, 11 Aug 2008 21:02:24 -0000

Hi,

Now it's possible to implement savedefault with load_env and save_env,
but the problem is we need to add it to every menuitem, it's tedious
process, and new item don't get it automatically.

I'm thinking about using menu hook to solve this. I can think of two
implementation:

1. Function interface

We can install hooks, which get called just before the menu is invoked.

2. Script interface

We can use certain variable to specific the command to use, for example:

set MENU_PRELOAD=save_env default

The first menu is easier to implement, but the second one is more flexible.

btw, we can also use this to implement the password command. Just
before the menu is executed, we call the hook. If the password is not
match, we return false and it quit. But it's a little tricky this
time, as some item may not be protected. For this, we introduce
another concept, the attributes of an menu item. For example, we can
set an lock attribute that indicate that this item should be verified
for password. The attribute list is passed to the hook function, so
they can just lookup it's value and decide what to do.

Note that the attribute concept is already used in Colin's GSOC
project, it uses to specific the icon of a boot item, we just extent
it to include other attributes.

-- 
Bean


