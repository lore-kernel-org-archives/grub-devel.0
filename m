Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KbImJ-00061s-SI
	for mharc-grub-devel@gnu.org; Thu, 04 Sep 2008 13:37:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KbImH-00061G-Fv
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:37:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KbImF-00060k-2Q
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:37:52 -0400
Received: from [199.232.76.173] (port=48495 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KbImE-00060h-TS
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:37:50 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:5588)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KbImD-0006UB-PF
	for grub-devel@gnu.org; Thu, 04 Sep 2008 13:37:50 -0400
Received: by ti-out-0910.google.com with SMTP id u5so20162tia.10
	for <grub-devel@gnu.org>; Thu, 04 Sep 2008 10:37:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=g2y6Uwm491rYWUiDOfNOLdNOp+cw7xR59kB/5wfJgy4=;
	b=XxjTFsqSccgKLVTkhMx0At1RKzwefq8GDmp+RmMt2CCuGqO3Bnya9ELsBs3sGeXBMg
	qRa6icn0AqShrNM672sdXFwyVkoIb7ikWGej7hHyNzcf7C7LOw45vQqx9AvgRgVQK6F9
	TUle6tfrATVKtrZ/J5PjY/mNordl7v6uilP+Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=S5/+0zSz71mt7LB6IvrswWJkjuqCZKQq8bJKojg3dQmpcVbkkbWfYDY/3H4bnQsl+Q
	eCwZyEnLsBBIpTzB95i/LpY4YFLu05Mu1x31avGfrCl3q20cxhe4q+seUmwR28BswNRQ
	FAhhGCT9Nd46mzllrkj+6WdBqKRly6MfldjF8=
Received: by 10.110.46.3 with SMTP id t3mr13448783tit.33.1220549866278;
	Thu, 04 Sep 2008 10:37:46 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Thu, 4 Sep 2008 10:37:46 -0700 (PDT)
Message-ID: <ca0f59980809041037s31c7dd04s4f4fb67e520f550d@mail.gmail.com>
Date: Fri, 5 Sep 2008 01:37:46 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <577899.36414.qm@web31604.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_88541_13425728.1220549866280"
References: <577899.36414.qm@web31604.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Windows,grub and grub2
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
X-List-Received-Date: Thu, 04 Sep 2008 17:37:54 -0000

------=_Part_88541_13425728.1220549866280
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Tue, Sep 2, 2008 at 1:01 AM, Viswesh S <viswesh_vichu@yahoo.com> wrote:
>
>
> ----- Original Message ----
> From: Bean <bean123ch@gmail.com>
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Sent: Monday, 1 September, 2008 9:05:48 PM
> Subject: Re: Windows,grub and grub2
>
> On Mon, Sep 1, 2008 at 11:27 PM, Viswesh S <viswesh_vichu@yahoo.com> wrote:
>>
>>
>
> Hi,
>
> Perhaps you can upload the boot sector file ? I can dissemble it to
> see where the error is printed.
>
> --
> Bean
> Hi,
>
>
> I was just trying out a way to disassemble it, as objdump didnt give it to
> me.I think I am not giving the right option,I suppose for binary.Let me know
> how to disassemble the binary.
>
>
>
> I have attached the boot record.

Hi,

I'm sorry for the delay, I'm a little busy in the last few days.

I have disassemble the boot sector, there are three places where the
error could occur, please chain load the file in the attachment and
write down the screen output:

chainloader /ntfsnew
boot

-- 
Bean

------=_Part_88541_13425728.1220549866280
Content-Type: application/zip; name=ntfsnew.zip
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fkpnq4ur1
Content-Disposition: attachment; filename=ntfsnew.zip

UEsDBBQAAAAIAJYLJTlb9Ux4tgEAAAACAAAHAAAAbnRmc25ld3sdNMEvxC1YAQgYmDgYIOAHA4M9
w38ghoAGIHz99iELhMcDJu/J+YHpb0DMCMQvyqoltldLbAGJvfjA8MvwQN+FPQw1vzMOsMvLZWQy
nO4Q42NIa7RjZgBZVyqxxXH3qtCzwi+OMhTxNP4OXVXK9v0gI0Mp88sVDHLNbyQypBi2eHQBtXQ+
E5MHKpvHML/5iMS8CPmie9Zs3AylNxbzMxzU42dgkYsyvL2TQUHzYNp/NkEGZjF+hr5D/9nEGF4I
MWgeLH+/70XNi8MML8MYUvLzUhnSEuTY0hYKMqQxs8kwyKVlgBybFsAWnMHIkCHAsMUJZKGYfOcz
oIW6DGmR0VFpkWmR8kViyGbziTGU7maXT0s8vM+x9uXf/6lFRflFDHPY5MT4Ejqf7mutfRHM0FvD
9N/0OKstw4tAhu4whhehDPsW175wZehn7fzn6tpgw1B6d9/S2hdaDIny8vLscw8zuHgGezoFBAc4
RbhEOEc4RjgHBwe7BLsGu7l7BjAoMPByMQDdKr+Fbzc7w581HAdKWM4KvP5+eCcLw8FDLB0XVPht
uIqYdH6yGJwVePT2MAPxIHQVAFBLAQIUABQAAAAIAJYLJTlb9Ux4tgEAAAACAAAHAAAAAAAAAAAA
ICAAAAAAAABudGZzbmV3UEsFBgAAAAABAAEANQAAANsBAAAAAA==
------=_Part_88541_13425728.1220549866280--


