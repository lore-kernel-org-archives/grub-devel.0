Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JWMcZ-0001p4-Jp
	for mharc-grub-devel@gnu.org; Mon, 03 Mar 2008 21:11:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JWMcX-0001oI-AM
	for grub-devel@gnu.org; Mon, 03 Mar 2008 21:11:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JWMcV-0001na-R9
	for grub-devel@gnu.org; Mon, 03 Mar 2008 21:11:08 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JWMcV-0001nT-In
	for grub-devel@gnu.org; Mon, 03 Mar 2008 21:11:07 -0500
Received: from hs-out-0708.google.com ([64.233.178.247])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JWMcV-0004Ms-2a
	for grub-devel@gnu.org; Mon, 03 Mar 2008 21:11:07 -0500
Received: by hs-out-0708.google.com with SMTP id 55so287189hsc.10
	for <grub-devel@gnu.org>; Mon, 03 Mar 2008 18:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=a5R0yBFzxPUxViv/y08h90p18cKssBGmMHez/RQWj94=;
	b=GEVJ/mPH7HuL9TiaOSkP266Gfa+uT85c39VR1UIb/NDyWdlNN+A5JTZ5hpx5GMRdTBmmqQ2+ay1ocnPDbKCvmWcWbHVFwgV7AKA4foW2jBeu540bAPrF+Eypm5W/q2JQsVujGD/d4zGxwrZVRBqax/pY2URjBh2+BkZ+sVuTQ8o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=mduwbG1qK1+RljjZC2e3GxF4f67m98/9pRvQbuweLwV9vNV9r7eRvFKpIfZEDxrmdd8/NMB15pYln8RLh/iOXXlKS9smmCkAQGjezD/FUqkFg73z7Jj3u4WvcKf6CDGPpc+BLwxnZCI+DSRf7zvk6kxyDXTGw+wv7cjV5TYlqLk=
Received: by 10.100.134.10 with SMTP id h10mr880183and.8.1204596666078;
	Mon, 03 Mar 2008 18:11:06 -0800 (PST)
Received: by 10.70.16.20 with HTTP; Mon, 3 Mar 2008 18:11:06 -0800 (PST)
Message-ID: <5cc84b460803031811i41a8702chc5159133e9c6f5d3@mail.gmail.com>
Date: Tue, 4 Mar 2008 02:11:06 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_15152_2240308.1204596666080"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Create floppy emulation boot CD with grub-mkimage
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
X-List-Received-Date: Tue, 04 Mar 2008 02:11:09 -0000

------=_Part_15152_2240308.1204596666080
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

>>* *>* OK, e.g.*
>>* *
>>* . --emulation=TYPE        select El Torito boot emulation type floppy*
>>* .                         or none (default) (cdrom only)*
>>* *
>>* *
>>* Or with the help syntax used by the grub binaries:*
>>* *
>>* . --emulation=(floppy|none) select El Torito boot emulation type (cdrom
*
>>* only)*
>>* .                           [default=none]*

>I don't mind either way.  Anyone else does?

Doesnt "El Torito" mean using no emulation?

if so id word it differently since it is confusing otherwise...

*--emulation=(floppy|eltorito)   if '--image-type=cdrom', this specifies the
method used to boot **[default=eltorito]*

------=_Part_15152_2240308.1204596666080
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>&gt;&gt;<i> </i>&gt;<i> OK, e.g.</i><br>&gt;&gt;<i> </i><br>&gt;&gt;<i> . --emulation=TYPE&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; select El Torito boot emulation type floppy</i><br>&gt;&gt;<i> .&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; or none (default) (cdrom only)</i><br>
&gt;&gt;<i> </i><br>&gt;&gt;<i> </i><br>&gt;&gt;<i> Or with the help syntax used by the grub binaries:</i><br>&gt;&gt;<i> </i><br>&gt;&gt;<i> . --emulation=(floppy|none) select El Torito boot emulation type (cdrom </i><br>
&gt;&gt;<i> only)</i><br>&gt;&gt;<i> .&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; [default=none]</i><br><br>&gt;I don&#39;t mind either way.&nbsp; Anyone else does?<br><br>Doesnt&nbsp;&quot;El Torito&quot; mean using no emulation?</div>
<div>&nbsp;</div>
<div>if so id word it differently since it is confusing otherwise...</div>
<div>&nbsp;</div>
<div><i>--emulation=(floppy|eltorito)&nbsp;&nbsp; if &#39;<em>--image-type=cdrom&#39;, this specifies the method used to boot&nbsp;</em></i><i>[default=eltorito]</i></div>

------=_Part_15152_2240308.1204596666080--


