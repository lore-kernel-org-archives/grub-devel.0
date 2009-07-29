Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MW5Ep-0004nN-VS
	for mharc-grub-devel@gnu.org; Wed, 29 Jul 2009 05:14:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MW5En-0004mg-RQ
	for grub-devel@gnu.org; Wed, 29 Jul 2009 05:14:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MW5Ek-0004l5-3p
	for grub-devel@gnu.org; Wed, 29 Jul 2009 05:14:17 -0400
Received: from [199.232.76.173] (port=53895 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MW5Ej-0004ky-MW
	for grub-devel@gnu.org; Wed, 29 Jul 2009 05:14:13 -0400
Received: from smtp4-g21.free.fr ([212.27.42.4]:60791)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <blusseau@zetam.org>) id 1MW5Ej-0008UC-10
	for grub-devel@gnu.org; Wed, 29 Jul 2009 05:14:13 -0400
Received: from smtp4-g21.free.fr (localhost [127.0.0.1])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 09D124C80E8
	for <grub-devel@gnu.org>; Wed, 29 Jul 2009 11:14:07 +0200 (CEST)
Received: from [192.168.1.2] (mar06-2-88-175-100-234.fbx.proxad.net
	[88.175.100.234])
	by smtp4-g21.free.fr (Postfix) with ESMTP id 738C24C815A
	for <grub-devel@gnu.org>; Wed, 29 Jul 2009 11:14:04 +0200 (CEST)
Message-Id: <CC8519A0-7C50-49A5-8682-5046A23F0689@zetam.org>
From: Yves Blusseau <blusseau@zetam.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (Apple Message framework v935.3)
Date: Wed, 29 Jul 2009 11:14:03 +0200
X-Mailer: Apple Mail (2.935.3)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Patch to compile boot.img properly on OSX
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
X-List-Received-Date: Wed, 29 Jul 2009 09:14:18 -0000

Hi,

Pavel, is it ok to commit the patch so we can generate boot.img from  
OSX ? (using L_ label as far as i remember).

Regards,
Yves Blusseau


