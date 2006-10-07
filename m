Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GW8n5-0008Ee-5a
	for mharc-grub-devel@gnu.org; Sat, 07 Oct 2006 05:48:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GW8n3-0008Av-TK
	for grub-devel@gnu.org; Sat, 07 Oct 2006 05:48:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GW8n3-00088t-2a
	for grub-devel@gnu.org; Sat, 07 Oct 2006 05:48:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GW8n2-00088E-PY
	for grub-devel@gnu.org; Sat, 07 Oct 2006 05:48:16 -0400
Received: from [64.233.182.189] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GW8u7-0005r4-D2
	for grub-devel@gnu.org; Sat, 07 Oct 2006 05:55:35 -0400
Received: by nf-out-0910.google.com with SMTP id x4so76758nfb
	for <grub-devel@gnu.org>; Sat, 07 Oct 2006 02:48:15 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=DX+4r53q0LZxKIdoPmpErEIDCDFn3dY23YtkL5NwE/V8DQPA6/OQXUT9XpLsxfzh3pqFt9/ihhDDTEslPNTKya4irvpRdGL1ohHR1fn9ruFBiYqXAW6dxLViF/J65QXd0Uh+/Q70SO2WVmXTOi7sv8efyVbzEzu1PpCiuq3P7iQ=
Received: by 10.78.136.9 with SMTP id j9mr2799446hud;
	Sat, 07 Oct 2006 02:48:15 -0700 (PDT)
Received: by 10.78.128.1 with HTTP; Sat, 7 Oct 2006 02:48:15 -0700 (PDT)
Message-ID: <67d53e40610070248x58474ce2uf08a072035b1c20@mail.gmail.com>
Date: Sat, 7 Oct 2006 12:48:15 +0300
From: "Markus Laire" <malaire@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87fye11dzy.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <67d53e40610061018k71d83bcw5f45f770e36aac87@mail.gmail.com>
	<87fye11dzy.fsf@xs4all.nl>
Subject: Re: Scripting - write to HD support?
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
X-List-Received-Date: Sat, 07 Oct 2006 09:48:18 -0000

On 10/6/06, Marco Gerards <mgerards@xs4all.nl> wrote:
> > Alternative idea would be to create a partition (without any
> > filesystem) specifically for saving some data from grub, and then grub
> > would just give a read/write access to that partition as a single
> > block of data.
>
> I don't like this, it will make it hard or impossible to install GRUB
> on certain systems.

Maybe you misunderstood me a bit.
I didn't mean that grub would need to know which partition has this
"special" status. Instead grub would give a general read/write access
to any partition as a single block of data, and user would then use
the partition he wants.

e.g.
    # Read 1024 bytes from partition (hd0,3) starting at position 0
    data = read (hd0,3), 0, 1024;
    # Write new data to that same position
    write (hd0,3), 0, newdata;

-- 
Markus Laire


