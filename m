Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NH1BB-00076N-KK
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2009 15:24:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NH1B9-00076A-IW
	for grub-devel@gnu.org; Sat, 05 Dec 2009 15:24:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NH1B4-00075Z-F3
	for grub-devel@gnu.org; Sat, 05 Dec 2009 15:24:30 -0500
Received: from [199.232.76.173] (port=47032 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NH1B4-00075W-BT
	for grub-devel@gnu.org; Sat, 05 Dec 2009 15:24:26 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:37522 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NH1B3-0005Or-TP
	for grub-devel@gnu.org; Sat, 05 Dec 2009 15:24:26 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NH1B1-000714-UH
	for grub-devel@gnu.org; Sat, 05 Dec 2009 21:24:24 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NH1B1-0000sO-9S
	for grub-devel@gnu.org; Sat, 05 Dec 2009 21:24:23 +0100
Date: Sat, 5 Dec 2009 21:24:23 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091205202423.GB32638@thorin>
References: <20091205193102.GA25867@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091205193102.GA25867@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: normal/*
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
X-List-Received-Date: Sat, 05 Dec 2009 20:24:32 -0000

On Sat, Dec 05, 2009 at 07:31:02PM +0000, Carles Pina i Estany wrote:
> 
> Hello,
> 
> I have finished in my computer normal/* (looks very nice to see Grub2
> screens in Catalan :-) ).
> 
> There is one string in function grub_normal_reader_init:
> 
> -------
>   grub_printf (_("\
>  [ Minimal BASH-like line editing is supported. For the first word, TAB\n\
>    lists possible command completions. Anywhere else TAB lists possible\n\
>    device/file completions.%s ]\n\n"),
>                reader_nested ? " ESC at any time exits." : "");
> -------
> 
> I could use the grub_printf_indent but then on screen would look like:
> 
>     [ Minimal BASH-like line editing is supported. For the first word, TAB
>     lists possible command completions. Anywhere else TAB lists possible
>     device/file completions.  ESC at any time exits. ]
> 
> Do you want to extend a bit grub_printf_indent to support the special indenting
> of "[" or doesn't matter?
> 
> My opinion is that doesn't matter, keep it simple. But if we prefer the other
> way I would do.

Doesn't matter.  But if you do this, please remove the brackets.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


