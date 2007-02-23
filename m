Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HKfVr-0006N0-4q
	for mharc-grub-devel@gnu.org; Fri, 23 Feb 2007 13:51:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HKfVq-0006Ms-A4
	for grub-devel@gnu.org; Fri, 23 Feb 2007 13:51:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HKfVn-0006Mg-Sz
	for grub-devel@gnu.org; Fri, 23 Feb 2007 13:51:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HKfVn-0006Md-Na
	for grub-devel@gnu.org; Fri, 23 Feb 2007 13:51:19 -0500
Received: from wx-out-0506.google.com ([66.249.82.234])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HKfVn-0007tt-BL
	for grub-devel@gnu.org; Fri, 23 Feb 2007 13:51:19 -0500
Received: by wx-out-0506.google.com with SMTP id s17so580050wxc
	for <grub-devel@gnu.org>; Fri, 23 Feb 2007 10:51:18 -0800 (PST)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:from:to:subject:date:message-id:mime-version:content-type:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer:in-reply-to:importance:x-mimeole;
	b=sGxUif8aKJrfR1YlaZK7qR4cXj6GJq2EnVSp4FGEdh2Z0vNRV9pu7o8rYwPZjdejUc9qAaf05fUUIKh3wLti2Ad9e8QT9w1pwlNOTnYX0ASBxE/FMEUKrsQdw0ZhW3bb8BH5PwB3rBmQXkv6JUY3TbFXo/nPMj5aXfH+KKH4BXo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:from:to:subject:date:message-id:mime-version:content-type:content-transfer-encoding:x-priority:x-msmail-priority:x-mailer:in-reply-to:importance:x-mimeole;
	b=rh/dXLOHrJbeV2jaXkt6ET7qmF5w9SNIrTiSWurbbVJjyKxWfroh7itJqscUZlKQp71yL5dpnzNjMqIIAa8Qs31HO2UWsgdGCHHwTF3aP+qa9v8PsoZwUN2eGVCYivzhOKKiViRk7hdqPZxaAT82yBLHYVzS86uo8NcidSwQ96I=
Received: by 10.70.40.1 with SMTP id n1mr4036117wxn.1172256677777;
	Fri, 23 Feb 2007 10:51:17 -0800 (PST)
Received: from asinusaureus ( [83.45.232.48])
	by mx.google.com with ESMTP id h36sm3827529wxd.2007.02.23.10.51.15;
	Fri, 23 Feb 2007 10:51:16 -0800 (PST)
From: "Ernest Sales" <ersaloz@gmail.com>
To: <grub-devel@gnu.org>
Date: Fri, 23 Feb 2007 19:51:14 +0100
Message-ID: <000401c7577b$99c99f70$2101a8c0@asinusaureus>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6626
In-Reply-To: <45db2a0f.383ee22a.682f.5298SMTPIN_ADDED@mx.google.com>
Importance: Normal
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3028
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: RE: Fancy menu requirements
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
X-List-Received-Date: Fri, 23 Feb 2007 18:51:22 -0000



On Mon, 19 Feb 2007 15:16:25 -0500, "Jason Morganson" =
<jmorganson@gmail.com>
wrote:

> Because of how important this feature will be to GRUB I wanted to put =
this
up where everyone can change and comment on it.

Do you really think a boot manager needs graphics and soft fonts?

I find text menus smart enough for this, the beauty of simplicity if you
like.

On the other hand, what I would ask for is self-containment (code in =
first
disc sector, or else in its own partition) and autodetect-and-config as =
a
start point to further customization. I took a glance at GRUB's site, I =
am
loosely following this list for a while, and can't yet figure if GRUB
supports these features.

Maybe we can't see the forest for the trees?

Regards,
Ernest



