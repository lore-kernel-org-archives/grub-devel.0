Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GmRuo-0006wT-5w
	for mharc-grub-devel@gnu.org; Tue, 21 Nov 2006 04:27:42 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GmRuk-0006vA-U2
	for grub-devel@gnu.org; Tue, 21 Nov 2006 04:27:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GmRui-0006uK-LO
	for grub-devel@gnu.org; Tue, 21 Nov 2006 04:27:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GmRuh-0006u3-Ch
	for grub-devel@gnu.org; Tue, 21 Nov 2006 04:27:35 -0500
Received: from [64.233.182.187] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GmRuh-0005Wm-2w
	for grub-devel@gnu.org; Tue, 21 Nov 2006 04:27:35 -0500
Received: by nf-out-0910.google.com with SMTP id d4so117189nfe
	for <grub-devel@gnu.org>; Tue, 21 Nov 2006 01:27:33 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=SfRBsuXVcXtuFrel+zO5uaqOo05GLqxllafSSuk/KdBh7lH0IBo0tQSYgsXqQziW+M7HcPKh+vFP/nXgTbsb6iofpPElXfLJWC/UCoXyZM9GBZctmsQUZlQVfuYivgGOIMMkuI96IzESJqMa97D2VwvVtKs7cDFMWDB4o77rPu4=
Received: by 10.49.90.4 with SMTP id s4mr415762nfl.1164101253569;
	Tue, 21 Nov 2006 01:27:33 -0800 (PST)
Received: by 10.49.87.17 with HTTP; Tue, 21 Nov 2006 01:27:33 -0800 (PST)
Message-ID: <212696550611210127t2d4a9265i9127a2f4089a9d42@mail.gmail.com>
Date: Tue, 21 Nov 2006 17:27:33 +0800
From: "zhihang wang" <zhihang.wang@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1164049811.32262.42.camel@basalt>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_35369_251379.1164101253289"
References: <212696550611181942ja737a24uf938c5553fae2b63@mail.gmail.com>
	<1164049811.32262.42.camel@basalt>
Subject: Re: why I can't build grub under the ubuntu 6.10? Here is the log
	file.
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
X-List-Received-Date: Tue, 21 Nov 2006 09:27:39 -0000

------=_Part_35369_251379.1164101253289
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

what is autogen.sh?
Where can I download it?

On 11/21/06, Hollis Blanchard <hollis@penguinppc.org> wrote:
>
> On Sat, 2006-11-18 at 22:42 -0500, zhihang wang wrote:
> >
> > configure:2132: checking for C compiler default output file name
> > configure:2135: gcc    conftest.c  >&5
> > as: unrecognized option `--32'
>
> This seems to be the problem. I cannot see anything in GRUB that uses
> this (invalid) switch, so I wonder where it could come from.
>
> Does running "autogen.sh" fix it?
>
> -Hollis
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Best Regards
zhihang wang

------=_Part_35369_251379.1164101253289
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

what is autogen.sh?<br>Where can I download it?<br><br><div><span class="gmail_quote">On 11/21/06, <b class="gmail_sendername">Hollis Blanchard</b> &lt;<a href="mailto:hollis@penguinppc.org">hollis@penguinppc.org</a>&gt; wrote:
</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">On Sat, 2006-11-18 at 22:42 -0500, zhihang wang wrote:<br>&gt;<br>&gt; configure:2132: checking for C compiler default output file name
<br>&gt; configure:2135: gcc&nbsp;&nbsp;&nbsp;&nbsp;conftest.c&nbsp;&nbsp;&gt;&amp;5<br>&gt; as: unrecognized option `--32'<br><br>This seems to be the problem. I cannot see anything in GRUB that uses<br>this (invalid) switch, so I wonder where it could come from.
<br><br>Does running &quot;autogen.sh&quot; fix it?<br><br>-Hollis<br><br><br><br>_______________________________________________<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote></div><br><br clear="all"><br>-- <br>Best Regards<br>zhihang wang

------=_Part_35369_251379.1164101253289--


