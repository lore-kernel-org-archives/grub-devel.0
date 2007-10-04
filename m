Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IdYZN-0006fS-RY
	for mharc-grub-devel@gnu.org; Thu, 04 Oct 2007 17:49:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IdYZM-0006d0-Dn
	for grub-devel@gnu.org; Thu, 04 Oct 2007 17:49:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IdYZJ-0006Wx-HO
	for grub-devel@gnu.org; Thu, 04 Oct 2007 17:49:19 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IdYZJ-0006WW-8z
	for grub-devel@gnu.org; Thu, 04 Oct 2007 17:49:17 -0400
Received: from ug-out-1314.google.com ([66.249.92.171])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <lydianknight@gmail.com>) id 1IdYZI-0003Qd-UB
	for grub-devel@gnu.org; Thu, 04 Oct 2007 17:49:17 -0400
Received: by ug-out-1314.google.com with SMTP id m4so477230uge
	for <grub-devel@gnu.org>; Thu, 04 Oct 2007 14:49:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:subject:from:to:in-reply-to:references:content-type:date:message-id:mime-version:x-mailer:content-transfer-encoding;
	bh=gUaGI6jw52H2Z9BwcjDZeNn2TPK0p81GU9wp5IPb+/o=;
	b=IvJCLThakFErvpE/ClOtQxFE3GQ45BlpzVuIfA8uY84f7zlg5KUy5djcWrAslCaOT2V/pMRgyyzi/adSD6beH9+D3d1B0SeVtqJNMfgJ8YQDAqwFN3sXaEXbtpU8+HjGQfk+tZgQp77MpE6gNnIiCOWmO3enNu3B0o5IKbCdruw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:subject:from:to:in-reply-to:references:content-type:date:message-id:mime-version:x-mailer:content-transfer-encoding;
	b=WlV3+YBbR+PlJNffR40doeMXgp5OZiqjxADtciExXCJM9ARvd/Mu7VH8UznyoTOTQY8JdanrA6Saks9ck+WsqMmHIxz25l0NlD5DsEjAhFL7c5j41qPpvg/r7+WlxGZPBvjHj82CSpJne5gafPar0D8k8sCgpq+hIhpIP53+UwM=
Received: by 10.66.184.17 with SMTP id h17mr2509900ugf.1191534555794;
	Thu, 04 Oct 2007 14:49:15 -0700 (PDT)
Received: from ?192.168.1.20? ( [88.23.180.132])
	by mx.google.com with ESMTPS id b36sm2432640ika.2007.10.04.14.49.13
	(version=SSLv3 cipher=RC4-MD5); Thu, 04 Oct 2007 14:49:14 -0700 (PDT)
From: Julio Meca Hansen <lydianknight@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20071004205358.GC23726@thorin>
References: <1191479331.2427.0.camel@mobile.box.org>
	<20071004205358.GC23726@thorin>
Content-Type: text/plain
Date: Thu, 04 Oct 2007 23:50:07 +0200
Message-Id: <1191534607.2586.5.camel@mobile.box.org>
Mime-Version: 1.0
X-Mailer: Evolution 2.10.1 
Content-Transfer-Encoding: 7bit
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: multiboot code asking for stubs-32.h under x86-64?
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
X-List-Received-Date: Thu, 04 Oct 2007 21:49:20 -0000

hmm... a regression test? but... the only thing that's not behaving
properly in my almost-fully-compiled system is the search for
stubs-32.h, I suppose the correct behaviour would be to search just for
stubs.h or in the excessive case, for stubs-64.h, but as I have a pure64
system there's not any presence of 32bit libraries...

anyway... if grub-1.95 can support journaled ext3 filesystems, it would
suffice to me, but I'm not sure and I was quite afraid of messing
something...

to be honest, I'm not much of an experienced programmer in linux and
performing a regression tests looks like a bit difficult, and you're
refering to wine instructions, but my system, to be clear... just needs
grub2 in order to obtain the 'stage 1' system status, that's...

just pure console linux, no aditional libraries, not any kind of X
server, no desktop, and so on... so I need this step successfully
fulfilled

(and to continue being honest, I thought maybe you as developers would
have an idea of what could have been changed :S)

Julio

On Thu, 2007-10-04 at 22:53 +0200, Robert Millan wrote:
> On Thu, Oct 04, 2007 at 08:28:51AM +0200, Julio Meca Hansen wrote:
> > 
> > How can I cleanly compile grub2 without this error? grub-1.95 compiles
> > just fine, but not the cvs version, so something must have changed since
> > that...
> 
> If the bug is not obvious, sounds like a regression test [1] would be helpful.
> 
> [1] e.g. see http://www.winehq.org/site/docs/winedev-guide/x1344
> 



