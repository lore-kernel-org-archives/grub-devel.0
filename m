Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRk7D-0002HG-GU
	for mharc-grub-devel@gnu.org; Fri, 17 Jul 2009 05:52:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRk7A-0002GW-EA
	for grub-devel@gnu.org; Fri, 17 Jul 2009 05:52:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRk75-0002E5-Se
	for grub-devel@gnu.org; Fri, 17 Jul 2009 05:52:27 -0400
Received: from [199.232.76.173] (port=53067 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRk74-0002Dk-Vm
	for grub-devel@gnu.org; Fri, 17 Jul 2009 05:52:23 -0400
Received: from mail-pz0-f202.google.com ([209.85.222.202]:50219)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MRk73-0000u7-9g
	for grub-devel@gnu.org; Fri, 17 Jul 2009 05:52:22 -0400
Received: by pzk40 with SMTP id 40so493006pzk.14
	for <grub-devel@gnu.org>; Fri, 17 Jul 2009 02:52:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=BndvOXBTdIBzNSm4pwW0Kc3HpiuX5g3ubAhVqysPnHU=;
	b=vxo3BOonlrdSJZKQ/mrx2WGb9W3OQoargsSLpOyu+6T+Wl0ADAZEpdaZVNLeBc4RcJ
	tvp9Rg6vZo8XTnedQcQQ1PRHyJRPvSBalAQmowfPXOHLSr9sX030gWEf1ZSLIZbWROWt
	p0OX06FjqF344k7gu+8WtQWEnsL5T7/LDm5Sg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Q6JlmlgMBN02U7vwvwbf+KblEEqL9ly5wSunIG30M7n6dvdJi14iewgTALIgKyIdMD
	r8rZRik9fdTS/3PY4mHvC3RKrasU3FYuEkQ46VRrnzoqKv4njmjuGOX1nSHu8/1pdDD5
	Fyscgervj6W+W1R7n4F/27iMu1C6CHYdVKztM=
MIME-Version: 1.0
Received: by 10.114.185.8 with SMTP id i8mr1333694waf.85.1247824339756; Fri, 
	17 Jul 2009 02:52:19 -0700 (PDT)
Date: Fri, 17 Jul 2009 17:52:19 +0800
Message-ID: <ca0f59980907170252qca1c4a5vee0ee0855e0f8176@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: New developing branch of grub2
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
X-List-Received-Date: Fri, 17 Jul 2009 09:52:28 -0000

Hi,

I've created a repository at GitHub to hold some developing patches,
the main repos is at:

http://github.com/grub/grub/

master is the developing branch, while svn is the mirror of grub2 svn.

I also have a forked project at:

http://github.com/bean123/grub/

The lib branch contains the new object format code.

-- 
Bean


