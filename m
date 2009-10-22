Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N0to3-0002Da-F7
	for mharc-grub-devel@gnu.org; Thu, 22 Oct 2009 05:18:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N0to1-0002Cs-RK
	for grub-devel@gnu.org; Thu, 22 Oct 2009 05:18:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N0tnw-0002Am-Ri
	for grub-devel@gnu.org; Thu, 22 Oct 2009 05:18:01 -0400
Received: from [199.232.76.173] (port=47302 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N0tnw-0002Ah-L7
	for grub-devel@gnu.org; Thu, 22 Oct 2009 05:17:56 -0400
Received: from mail-px0-f203.google.com ([209.85.216.203]:39104)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1N0tnw-00080C-4Q
	for grub-devel@gnu.org; Thu, 22 Oct 2009 05:17:56 -0400
Received: by pxi41 with SMTP id 41so543354pxi.24
	for <grub-devel@gnu.org>; Thu, 22 Oct 2009 02:17:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=jYuwPlyg8vq/VDoTbwcwbWSDZ5vtbjeUcjvdulQHvGo=;
	b=R6FQgDR+PWLRw4ZkrJruHrX6xr07e9i0gwlQc+5GUMXBzK56hlnw717SMm444e9Z/n
	SyoxwHPNR0A5mU8jvvlfllUKaBNNMEnCJcZBYK1iLxYYVKT0PyAqSqN6na8nfd6vSH+x
	N833/t0l3KllkgaT1PRhBwQlmMwY75uDgU0Lk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=SVlAPulw9qk1zEVREuhdTMQ3Ga9dTNJfd7wSrCaiIqOZm9WeHSYAlxka25mD3YjiYI
	Xm/SuCD3j+B5t4NCvu6e1VRvC8iyRDxaZNoL1WBiqBerO+9SDJiCOycXxADR7UYF2XUx
	+tw6dKknEsmNcdtz2LFys66RIejkRbKMht2Hs=
MIME-Version: 1.0
Received: by 10.140.202.9 with SMTP id z9mr1696167rvf.30.1256203075463; Thu, 
	22 Oct 2009 02:17:55 -0700 (PDT)
Date: Thu, 22 Oct 2009 17:17:55 +0800
Message-ID: <ca0f59980910220217p11cfeb6x75895dd6c0935d89@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Experimental branch for GRUB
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
X-List-Received-Date: Thu, 22 Oct 2009 09:18:02 -0000

Hi,

I think it could be beneficial to have a experimental branch for GRUB.
Minor bug fixes can be applied to mainstream directly. But for big and
intrusive changes, such as the new menu system, we can place it in the
experimental branch first. Users interested in the latest fancy
feature can use the experimental branch, while more conservative users
can use mainstream code. When the code in experimental branch become
stable enough, we can integrate it back to the main repository.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


