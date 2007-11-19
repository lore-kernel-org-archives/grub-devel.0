Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iu0ty-0004fU-SJ
	for mharc-grub-devel@gnu.org; Mon, 19 Nov 2007 02:18:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iu0tv-0004co-Vt
	for grub-devel@gnu.org; Mon, 19 Nov 2007 02:18:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iu0tv-0004bu-2i
	for grub-devel@gnu.org; Mon, 19 Nov 2007 02:18:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iu0tu-0004bk-P6
	for grub-devel@gnu.org; Mon, 19 Nov 2007 02:18:34 -0500
Received: from outbound03.telus.net ([199.185.220.222] helo=defout.telus.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dvanhumb@sfu.ca>) id 1Iu0tu-0006vN-BR
	for grub-devel@gnu.org; Mon, 19 Nov 2007 02:18:34 -0500
Received: from priv-edtnaa06.telusplanet.net ([207.216.221.231])
	by priv-edtnes29.telusplanet.net
	(InterMail vM.7.08.02.02 201-2186-121-104-20070414) with ESMTP id
	<20071119071816.RPAT29940.priv-edtnes29.telusplanet.net@priv-edtnaa06.telusplanet.net>
	for <grub-devel@gnu.org>; Mon, 19 Nov 2007 00:18:16 -0700
Received: from [192.168.236.104] (d207-216-221-231.bchsia.telus.net
	[207.216.221.231])
	by priv-edtnaa06.telusplanet.net (BorderWare MXtreme Infinity Mail
	Firewall) with ESMTP id 57F9NHGVDG
	for <grub-devel@gnu.org>; Mon, 19 Nov 2007 00:18:31 -0700 (MST)
Message-ID: <474138C6.3070508@sfu.ca>
Date: Sun, 18 Nov 2007 23:18:30 -0800
From: Daryl Van Humbeck <dvanhumb@sfu.ca>
User-Agent: Thunderbird 1.5.0.14pre (X11/20071023)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20071110213136.GA18400@thorin>
	<87sl33rdoz.fsf@xs4all.nl>	<20071118115656.GB18369@thorin>
	<47402C4B.20907@nic.fi>
In-Reply-To: <47402C4B.20907@nic.fi>
Content-Type: multipart/alternative;
	boundary="------------040107020700030408010806"
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: serial port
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
X-List-Received-Date: Mon, 19 Nov 2007 07:18:36 -0000

This is a multi-part message in MIME format.
--------------040107020700030408010806
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit

Vesa Jääskeläinen wrote:
> Robert Millan wrote:
>   
>> On Sun, Nov 18, 2007 at 12:33:00PM +0100, Marco Gerards wrote:
>>     
>>> Robert Millan <rmh@aybabtu.com> writes:
>>> Perhaps because the serial command sets it up?  Although I agree it
>>> seems a bit weird that it works this way.  Perhaps it should be
>>> enabled with the same defaults from the beginning?
>>>
>>> One problem of initializing it is that hardware will be accessed,
>>> while it might not be desirable.
>>>       
>> Maybe we could move this to grub_term.init ?  This way hardware is not
>> accessed untill user requests a switch.
>>     
>
> This is the same way it works with gfxterm. You define video mode
> beforehand of the switch.
>
> But there is actually a one architectual issue here... How are we going
> to support graphical terminal and serial terminal at the same time? eg.
> allow user to enable multiple terminals...
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>   
Just thought I'd put my two cents in to this discussion, I'm not really 
planning on contributing code to Grub 2, though I might help stimulate 
discussion...

If you wanted to enable both serial and graphical terminals (or any 
other kind(s) of terminals, just that there are more than one enabled at 
once), you'd really have to switch to using the Model/View/Controller 
architecture for user interaction.

However there is also the difficulty that when you have two separate 
terminals into the same session (or whatever else you want to think of), 
that might become a security issue.

Just my two cents on this matter.

Hope this helps (though it might not),
Daryl Van Humbeck.

--------------040107020700030408010806
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<head>
  <meta content="text/html;charset=ISO-8859-1" http-equiv="Content-Type">
  <title></title>
</head>
<body bgcolor="#ffffff" text="#000000">
Vesa J&auml;&auml;skel&auml;inen wrote:
<blockquote cite="mid47402C4B.20907@nic.fi" type="cite">
  <pre wrap="">Robert Millan wrote:
  </pre>
  <blockquote type="cite">
    <pre wrap="">On Sun, Nov 18, 2007 at 12:33:00PM +0100, Marco Gerards wrote:
    </pre>
    <blockquote type="cite">
      <pre wrap="">Robert Millan <a class="moz-txt-link-rfc2396E" href="mailto:rmh@aybabtu.com">&lt;rmh@aybabtu.com&gt;</a> writes:
Perhaps because the serial command sets it up?  Although I agree it
seems a bit weird that it works this way.  Perhaps it should be
enabled with the same defaults from the beginning?

One problem of initializing it is that hardware will be accessed,
while it might not be desirable.
      </pre>
    </blockquote>
    <pre wrap="">Maybe we could move this to grub_term.init ?  This way hardware is not
accessed untill user requests a switch.
    </pre>
  </blockquote>
  <pre wrap=""><!---->
This is the same way it works with gfxterm. You define video mode
beforehand of the switch.

But there is actually a one architectual issue here... How are we going
to support graphical terminal and serial terminal at the same time? eg.
allow user to enable multiple terminals...



_______________________________________________
Grub-devel mailing list
<a class="moz-txt-link-abbreviated" href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a>
<a class="moz-txt-link-freetext" href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a>
  </pre>
</blockquote>
Just thought I'd put my two cents in to this discussion, I'm not really
planning on contributing code to Grub 2, though I might help stimulate
discussion...<br>
<br>
If you wanted to enable both serial and graphical terminals (or any
other kind(s) of terminals, just that there are more than one enabled
at once), you'd really have to switch to using the
Model/View/Controller architecture for user interaction.<br>
<br>
However there is also the difficulty that when you have two separate
terminals into the same session (or whatever else you want to think
of), that might become a security issue.<br>
<br>
Just my two cents on this matter.<br>
<br>
Hope this helps (though it might not),<br>
Daryl Van Humbeck.<br>
</body>
</html>

--------------040107020700030408010806--


