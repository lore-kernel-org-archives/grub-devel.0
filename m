Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M1Jie-00023w-15
	for mharc-grub-devel@gnu.org; Tue, 05 May 2009 08:25:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M1Jib-00023e-Oy
	for grub-devel@gnu.org; Tue, 05 May 2009 08:25:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M1JiZ-00023A-Ot
	for grub-devel@gnu.org; Tue, 05 May 2009 08:25:52 -0400
Received: from [199.232.76.173] (port=41240 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M1JiY-000232-HH
	for grub-devel@gnu.org; Tue, 05 May 2009 08:25:51 -0400
Received: from ey-out-1920.google.com ([74.125.78.144]:39493)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M1JiY-0005eN-4I
	for grub-devel@gnu.org; Tue, 05 May 2009 08:25:50 -0400
Received: by ey-out-1920.google.com with SMTP id 13so961351eye.24
	for <grub-devel@gnu.org>; Tue, 05 May 2009 05:25:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=NLv8SBL2fSobp9m3XWpsglZhnJ+tgTdGNgBPq/vBBPo=;
	b=M7xCjpZBioT4W6EkcGyGglU6glQgg9x7SitsvHp3yocOE5RuEDZdmQ/lqbRhJQKyvQ
	FA8/I7TLZ3tZE3UuyyR0y4uQRexW4ZM25srAq4SFgvCMrhc7oON0JiOu30kyDiEWGbyB
	vCk2En9t8w6Q6+K0xFK0yfUb8ZeQ8dRRIluTM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OFj8sYspWWwJBAMBRu79viKqpt3RIB82Rwji8GUAd1i7IPKE8T1jnE7xCmnpJgULB2
	KVrUcckpR0eDOTwCC+MYsB6LECGLdqxFBsn1hbmEEWaG7+1wqR0QhC7xL8aExSUTJaoQ
	/TJpcTPZDuzICok+nWCfJHl9bTuh7hY9cIiQI=
MIME-Version: 1.0
Received: by 10.210.51.18 with SMTP id y18mr4423880eby.5.1241526349202; Tue, 
	05 May 2009 05:25:49 -0700 (PDT)
In-Reply-To: <d7ead6de0905050523w2df12e01k6817f8ab340502a9@mail.gmail.com>
References: <20090504192725.GA19518@thorin>
	<ca0f59980905041257g19b56822i594a87fddd94e1ad@mail.gmail.com>
	<20090504203911.GC6649@thorin>
	<ca0f59980905042245m608161e8q809bec47a4ad4703@mail.gmail.com>
	<d7ead6de0905050523w2df12e01k6817f8ab340502a9@mail.gmail.com>
Date: Tue, 5 May 2009 14:25:49 +0200
Message-ID: <d7ead6de0905050525v2233ed37rbc19cde5e394c19a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174be8780606aa0469296150
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-dumpbios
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
X-List-Received-Date: Tue, 05 May 2009 12:25:54 -0000

--0015174be8780606aa0469296150
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, May 5, 2009 at 2:23 PM, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> > ... as Stefan points out (thanks Stefan) this may not be so
>> > straightforwarded.  I don't think this kind of tweaking is suitable
>> > for a setup that "Joe user" will get by default.
>> >
>> > Btw, if the video rom can be obtained directly from memory, why doesn't
>> > GRUB read it in runtime instead?
>>
>> Actually, the modified rom is what we need, as it contains information
>> such as DDC table which is detected on POST, the original rom is not
>> very useful in this respect.
>>
>> A better approach would be to fetch the rom from pci, then emulate the
>> POST process in grub2. But this need to port code from x86emu.
>>
> Default boot.efi passes to OSX kernel a blob device-properties containing
> some information about graphic and sound card. I'm nearly sure that it's
> retrieved from EFI and have an idea how but am not entirely sure yet.
>

Forgot the most important question: does it help in any way to generate a
suitable dump within grub itself?
-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174be8780606aa0469296150
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, May 5, 2009 at 2:23 PM, Vladimir=
 &#39;phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcod=
er@gmail.com">phcoder@gmail.com</a>&gt;</span> wrote:<br><blockquote class=
=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin=
: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br><br><div class=3D"gmail_quote"><div class=3D"im"><blockquote class=3D"g=
mail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt=
 0pt 0pt 0.8ex; padding-left: 1ex;"><div>&gt; ... as Stefan points out (tha=
nks Stefan) this may not be so<br>


&gt; straightforwarded. =A0I don&#39;t think this kind of tweaking is suita=
ble<br>
&gt; for a setup that &quot;Joe user&quot; will get by default.<br>
&gt;<br>
&gt; Btw, if the video rom can be obtained directly from memory, why doesn&=
#39;t<br>
&gt; GRUB read it in runtime instead?<br>
<br>
</div>Actually, the modified rom is what we need, as it contains informatio=
n<br>
such as DDC table which is detected on POST, the original rom is not<br>
very useful in this respect.<br>
<br>
A better approach would be to fetch the rom from pci, then emulate the<br>
POST process in grub2. But this need to port code from x86emu.<br>
</blockquote></div><div>Default boot.efi passes to OSX kernel a blob device=
-properties containing some information about graphic and sound card. I&#39=
;m nearly sure that it&#39;s retrieved from EFI and have an idea how but am=
 not entirely sure yet. </div>
</div></blockquote></div><br>Forgot the most important question: does it he=
lp in any way to generate a suitable dump within grub itself?<br>-- <br>Reg=
ards<br>Vladimir &#39;phcoder&#39; Serbinenko<br>

--0015174be8780606aa0469296150--


