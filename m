Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MrI1F-0007CI-0A
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 17:07:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MrI1C-00079v-NT
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:07:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MrI1B-00078N-3p
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:07:54 -0400
Received: from [199.232.76.173] (port=46695 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MrI1A-00078H-Qc
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:07:52 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:21316)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1MrI1A-00010e-DK
	for grub-devel@gnu.org; Fri, 25 Sep 2009 17:07:52 -0400
Received: by fg-out-1718.google.com with SMTP id e21so251793fga.12
	for <grub-devel@gnu.org>; Fri, 25 Sep 2009 14:07:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=dK2oYTuxozBmt0ZOm7L8UFRExPhfhDmK1cm6E9qhRBY=;
	b=CzrZFqHUEeREgOYB2zgfp8Tgnyiowz6hvjvRMebzIKJKLfNcnG+DtakzrlHxvUqBpR
	iw6UuhWaClqhyd517kiIulmmc82jSv45ugw/tNZLZpa3HLeloUB29MngoJOMWnjQ/Wcp
	jysL2RamlK1Y02W83TvKuNrIRJsfQhwYDBiws=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=Xhk8WGD5G2t8FH+fVERk4jd81/Fzy/E02DltljQkCDGvRuxHo1oM0lJxMcvgyrM8ge
	Gaxj1Ovx20Jwd3V8PIk5HCKUCjjuyNS9mL1QPGn4hYUPS2ahpnMH7WirQ2R8QUbVoY3M
	2eY4TeCFV47tvJf5rwDdMrYykDP0rZCi6rWrI=
MIME-Version: 1.0
Received: by 10.86.231.17 with SMTP id d17mr1329502fgh.46.1253912870697; Fri, 
	25 Sep 2009 14:07:50 -0700 (PDT)
Date: Fri, 25 Sep 2009 22:07:50 +0100
Message-ID: <ad2655cb0909251407tfa31a95sd5c05f07b6b6aa04@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: 16bit x86 assembler/disassembler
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
X-List-Received-Date: Fri, 25 Sep 2009 21:07:55 -0000

Hi,

Where is a 16bit x86 assembler/disassembler

I am assuming that one is using one for grub.
Does it do C to 16bit x86 code?

Kind Regards

James


