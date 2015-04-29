Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YnUzs-0002Rf-Bd
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2015 12:38:04 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57568)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnUzm-0002J8-AU
	for grub-devel@gnu.org; Wed, 29 Apr 2015 12:38:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnUzl-0008IH-10
	for grub-devel@gnu.org; Wed, 29 Apr 2015 12:37:58 -0400
Received: from mail-wi0-x22b.google.com ([2a00:1450:400c:c05::22b]:33310)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnUzk-0008I9-QN
	for grub-devel@gnu.org; Wed, 29 Apr 2015 12:37:56 -0400
Received: by wief7 with SMTP id f7so44402663wie.0
	for <grub-devel@gnu.org>; Wed, 29 Apr 2015 09:37:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=I+ClaJxHIIcVYy6lE7ZdlQQxvZKgML6c35J5IJIF2FI=;
	b=DH9u8SHlqQgNM7EZtNF8cvjc+JF0p7yDuoyNvMseaUA+uHjx3263WO4/9zcOCwABJB
	oA5zVuQeo4lOhKoqSN5nrq1QjuuU1MQPOTICZfC+RscCfVM1Q9i2agbKKCGRKWVdkUUT
	C7hwXvNo6TxVM1Nqx4GEc5IEADnPMK3/ySalmPsola6jIpF6bnoGJlCmngxKpR+lElf2
	QEyfRYy0wrD6bOyydqXQJiHvXMrdHILl5cXNdpgicIprDR1A2+2+w7IgufhbkYPkP0SP
	w6fHMlDwRiiygdha2nnESIfWmNai9Wy/0Yyoxr/DB4QXz06M8QQQDaKPheKfDqN0tU0O
	geOQ==
MIME-Version: 1.0
X-Received: by 10.180.10.102 with SMTP id h6mr7137363wib.37.1430325476042;
	Wed, 29 Apr 2015 09:37:56 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 09:37:55 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 09:37:55 -0700 (PDT)
In-Reply-To: <20150429162800.GA32494@aepfle.de>
References: <20150423080306.GA15265@aepfle.de>
	<CAA91j0XL3zt9PkyquuQ89oB-R1Hs+d=gKd3RQg6SC_iLQ-GBrQ@mail.gmail.com>
	<5540F299.4020304@gmail.com> <20150429151011.GA5931@aepfle.de>
	<CAEaD8JPbMYh38oT0NXkjh+tjJ8PfeeLCL9HrK82W1jzpvVqURg@mail.gmail.com>
	<20150429153527.GA12448@aepfle.de>
	<CAEaD8JPqbhSLWTPOTxCRJ_k9gYpH61OCK8nbXUhJzrPwuyfY+w@mail.gmail.com>
	<20150429154801.GA7715@aepfle.de>
	<CAEaD8JNkLUg5_k-VEerK39kyPVAuLBHEL93BryyiCVu7EwzRkg@mail.gmail.com>
	<20150429162800.GA32494@aepfle.de>
Date: Wed, 29 Apr 2015 18:37:55 +0200
Message-ID: <CAEaD8JONcdttsSYvNYNLEXedCqnGti8aMY2Hu+W9DQXaZ5h6Xg@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c2597ce9ab8e0514df9969
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 29 Apr 2015 16:38:02 -0000

--001a11c2597ce9ab8e0514df9969
Content-Type: text/plain; charset=UTF-8

On Apr 29, 2015 6:28 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
>
> On Wed, Apr 29, Vladimir 'phcoder' Serbinenko wrote:
>
> > There is a standard where to put it. See xen docs
>
> Yes, its like that:
> kernel="/usr/whatever/distro/grub.xen"
> extra="opt1=val opt2=val"
>
That's not what I meant. There is a standard on where to find files inside
the domU.
> And grub2 does not grab the cmdline provided via extra=. I think that
> providing root=xen/xvdb is the right way to control grub inside the
> domU.
> In anycase, what the OF does today in its init code is valid and should
> stay.
Mixing up namespaces is certainly not valid. This will lead to both
intended misuses like changing variables that shouldn't be and
unintentional when e.g. root=/dev/xvda2 meant for Linux will sneak into
grub breaking stuff
>  Once I find the time I will do the very same for PV grub.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a11c2597ce9ab8e0514df9969
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On Apr 29, 2015 6:28 PM, &quot;Olaf Hering&quot; &lt;<a href=3D"mailto:olaf=
@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt;<br>
&gt; On Wed, Apr 29, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt;<br>
&gt; &gt; There is a standard where to put it. See xen docs<br>
&gt;<br>
&gt; Yes, its like that:<br>
&gt; kernel=3D&quot;/usr/whatever/distro/grub.xen&quot;<br>
&gt; extra=3D&quot;opt1=3Dval opt2=3Dval&quot;<br>
&gt;<br>
That&#39;s not what I meant. There is a standard on where to find files ins=
ide the domU.<br>
&gt; And grub2 does not grab the cmdline provided via extra=3D. I think tha=
t<br>
&gt; providing root=3Dxen/xvdb is the right way to control grub inside the<=
br>
&gt; domU.<br>
&gt; In anycase, what the OF does today in its init code is valid and shoul=
d<br>
&gt; stay.<br>
Mixing up namespaces is certainly not valid. This will lead to both intende=
d misuses like changing variables that shouldn&#39;t be and unintentional w=
hen e.g. root=3D/dev/xvda2 meant for Linux will sneak into grub breaking st=
uff<br>
&gt;=C2=A0 Once I find the time I will do the very same for PV grub.<br>
&gt;<br>
&gt; Olaf<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a11c2597ce9ab8e0514df9969--

