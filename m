Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRBSP-0006bu-AK
	for mharc-grub-devel@gnu.org; Wed, 15 Jul 2009 16:52:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRBSN-0006bc-Pp
	for grub-devel@gnu.org; Wed, 15 Jul 2009 16:52:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRBSH-0006aI-W4
	for grub-devel@gnu.org; Wed, 15 Jul 2009 16:52:02 -0400
Received: from [199.232.76.173] (port=46423 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRBSH-0006aF-Rc
	for grub-devel@gnu.org; Wed, 15 Jul 2009 16:51:57 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:48675)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRBSH-0008G7-DS
	for grub-devel@gnu.org; Wed, 15 Jul 2009 16:51:57 -0400
Received: by ewy17 with SMTP id 17so4873097ewy.42
	for <grub-devel@gnu.org>; Wed, 15 Jul 2009 13:51:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=4pW6vmkkT6mrNgEyl2UOuHmqB/48C+JSH8WmBYFETLc=;
	b=TprD/db+11VixI/5exfjA878HIlRFyJQFCvlnvXY9TH+mHcSZrJgmC39AUmiayyttK
	+y0EAw9NJlWEY2iL75qeda/VqnTZgckpEDpO2LuqqX7q50z8YOxyD2kmREfq4jPrvV7F
	zUwBVRliW+/e9YIaee12NvOW+c6VVoqW84VWs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=lPrVv6XeOqP0INLfFgv3DR0FiQre2SX0jZxT5/mz4yJalbBzAQ964LYaIbDRVGmAL7
	DQM65wWBN8nRzCfCLbmG5CERnTLRkz/YRlm5o9phiEu62WEEKnMf3bF3CgN5c1kBrTYS
	RNCthXCKWuUu+JN04VzUxDX1NP/y0IHE3Qo4k=
MIME-Version: 1.0
Received: by 10.210.71.13 with SMTP id t13mr654881eba.56.1247691115355; Wed, 
	15 Jul 2009 13:51:55 -0700 (PDT)
Date: Wed, 15 Jul 2009 22:51:55 +0200
Message-ID: <d7ead6de0907151351y302c59c3xed2c4aaf6bc9c75f@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] reset USB controller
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
X-List-Received-Date: Wed, 15 Jul 2009 20:52:04 -0000

Hello, some BIOSes don't conform semaphore specification about handing
over the control on UHCI and/or EHCI controller. Most OS cope with it
by taking ownership regardless after some timeout. This however
increases booting time. Also some OSes don't cope with this quirk
correctly and are unable to access some devices. Here is a module to
forcibly remove BIOS ownership without timeout. It adds 2 commands:
ehcireste and uhcireset. I choose to name both functions analogously
even if actually only UHCI is really reset

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


