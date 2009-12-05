Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NH0LN-0005x7-Vm
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2009 14:31:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NH0LL-0005uW-Iq
	for grub-devel@gnu.org; Sat, 05 Dec 2009 14:30:59 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NH0LG-0005q9-Qs
	for grub-devel@gnu.org; Sat, 05 Dec 2009 14:30:58 -0500
Received: from [199.232.76.173] (port=59269 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NH0LG-0005py-JU
	for grub-devel@gnu.org; Sat, 05 Dec 2009 14:30:54 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:53639
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NH0LG-0001Ib-7d
	for grub-devel@gnu.org; Sat, 05 Dec 2009 14:30:54 -0500
Received: from pinux (82-45-164-87.cable.ubr06.hari.blueyonder.co.uk
	[82.45.164.87])
	by mail.pina.cat (Postfix) with ESMTP id DE138288F2FE0
	for <grub-devel@gnu.org>; Sat,  5 Dec 2009 20:30:52 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id D7A931A9DF; Sat,  5 Dec 2009 19:31:02 +0000 (GMT)
Date: Sat, 5 Dec 2009 19:31:02 +0000
From: Carles Pina i Estany <carles@pina.cat>
To: grub-devel@gnu.org
Message-ID: <20091205193102.GA25867@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: gettext: normal/*
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 05 Dec 2009 19:30:59 -0000


Hello,

I have finished in my computer normal/* (looks very nice to see Grub2
screens in Catalan :-) ).

There is one string in function grub_normal_reader_init:

-------
  grub_printf (_("\
 [ Minimal BASH-like line editing is supported. For the first word, TAB\n\
   lists possible command completions. Anywhere else TAB lists possible\n\
   device/file completions.%s ]\n\n"),
               reader_nested ? " ESC at any time exits." : "");
-------

I could use the grub_printf_indent but then on screen would look like:

    [ Minimal BASH-like line editing is supported. For the first word, TAB
    lists possible command completions. Anywhere else TAB lists possible
    device/file completions.  ESC at any time exits. ]

Do you want to extend a bit grub_printf_indent to support the special indenting
of "[" or doesn't matter?

My opinion is that doesn't matter, keep it simple. But if we prefer the other
way I would do.

-- 
Carles Pina i Estany
	http://pinux.info


