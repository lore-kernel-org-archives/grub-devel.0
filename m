Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KgAOW-00061Q-NB
	for mharc-grub-devel@gnu.org; Wed, 17 Sep 2008 23:41:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KgAOU-000615-MN
	for grub-devel@gnu.org; Wed, 17 Sep 2008 23:41:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KgAOQ-00060a-6m
	for grub-devel@gnu.org; Wed, 17 Sep 2008 23:41:25 -0400
Received: from [199.232.76.173] (port=35387 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KgAOQ-00060X-2b
	for grub-devel@gnu.org; Wed, 17 Sep 2008 23:41:22 -0400
Received: from wf-out-1314.google.com ([209.85.200.172]:2138)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jdshewey@gmail.com>) id 1KgAOQ-0002xy-1p
	for grub-devel@gnu.org; Wed, 17 Sep 2008 23:41:22 -0400
Received: by wf-out-1314.google.com with SMTP id 28so3470390wfc.24
	for <grub-devel@gnu.org>; Wed, 17 Sep 2008 20:41:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:mime-version:content-type;
	bh=9y+O+dCYo4Vjz/P993qUxWb7OJBZiok6n59SRcXA+C4=;
	b=bWGifKfqQsgCzlPwLkCqoUoZ6fvE2t/SkxRhryB03XXBJPDP/nHohNGR4IiLBUjZUu
	K4LHCPaI1FC7VzDzlmKwFE54qzaFwV2QrGUlQu/YdPBuiMPX8XFooZPpdCGJkU3udqU1
	SIP18hzmXVDQ2gmJG+k+ST/rfrq7sWrQF8WEE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=GBjbFwnsXzWm/hKBseIQ2RCk3lGeU3FPhFj+FUL6Jib6SLIf+zAkzS3LaqxHA0kZwi
	9lQC5pa5+m3qGS/soByLm14wvfih6HDBDCzpYoABqCnrOUYJ05RQ3JdgqRTBv8a40g5S
	2RN7/T7fVVI3f+TsEGKFX4LSfrvg9NsU+ffoo=
Received: by 10.142.135.16 with SMTP id i16mr1207049wfd.165.1221709280010;
	Wed, 17 Sep 2008 20:41:20 -0700 (PDT)
Received: by 10.142.154.11 with HTTP; Wed, 17 Sep 2008 20:41:19 -0700 (PDT)
Message-ID: <da3a2a260809172041k2f5f4768m3025679832c12b7@mail.gmail.com>
Date: Wed, 17 Sep 2008 23:41:19 -0400
From: "James Shewey" <jdshewey@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_16529_24675548.1221709280006"
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Problem booting os x and testing offer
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
X-List-Received-Date: Thu, 18 Sep 2008 03:41:27 -0000

------=_Part_16529_24675548.1221709280006
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

two things:

1) I am having trouble booting os x from grub. When I do "chainloader
/usr/standalone/i386/boot.efi" I get "Error: invalid signature". If I do
"chainloader -f /usr/standalone/i386/boot.efi" I get a blinking cursor and
my computer does not do anything else. Any suggestions on resolving this?

2) I am willing to do any testing that might be helpful on my penryn based
macbook pro. I have a BS in CS and am employed as a Linux and Mac Solutions
engineer for the company for which I work. Let me know if there is anything
I can do that will be helpful. Perhaps I can help to reveal some information
about blessing boot images.

-James Shewey

------=_Part_16529_24675548.1221709280006
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr">two things:<br><br>1) I am having trouble booting os x from grub. When I do &quot;chainloader /usr/standalone/i386/boot.efi&quot; I get &quot;Error: invalid signature&quot;. If I do &quot;chainloader -f /usr/standalone/i386/boot.efi&quot; I get a blinking cursor and my computer does not do anything else. Any suggestions on resolving this?<br>
<br>2) I am willing to do any testing that might be helpful on my penryn based macbook pro. I have a BS in CS and am employed as a Linux and Mac Solutions engineer for the company for which I work. Let me know if there is anything I can do that will be helpful. Perhaps I can help to reveal some information about blessing boot images. <br>
<br>-James Shewey<br></div>

------=_Part_16529_24675548.1221709280006--


