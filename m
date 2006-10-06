Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GVtLQ-0004lC-7L
	for mharc-grub-devel@gnu.org; Fri, 06 Oct 2006 13:18:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GVtLO-0004kZ-KK
	for grub-devel@gnu.org; Fri, 06 Oct 2006 13:18:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GVtLM-0004gF-8H
	for grub-devel@gnu.org; Fri, 06 Oct 2006 13:18:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GVtLL-0004fw-Vw
	for grub-devel@gnu.org; Fri, 06 Oct 2006 13:18:40 -0400
Received: from [66.249.92.171] (helo=ug-out-1314.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GVtSH-0006Sd-26
	for grub-devel@gnu.org; Fri, 06 Oct 2006 13:25:49 -0400
Received: by ug-out-1314.google.com with SMTP id 36so377154uga
	for <grub-devel@gnu.org>; Fri, 06 Oct 2006 10:18:38 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=qrHRYAhGKamupQRjebKgQdgop3BsBLtzy7HtPTGWBwmD0nXVK7sUTkq/1mbqhGGzoyEHbmH18vlxRYZrhe8YEN04AvbAqtN58eyHtnWQya54J2gxBHJv0V685rj4dMVy6LW7YKdvzjeWnyFK7ekxo/ln2VLEFZY4OWH6YfGRcCA=
Received: by 10.78.196.10 with SMTP id t10mr1967874huf;
	Fri, 06 Oct 2006 10:18:38 -0700 (PDT)
Received: by 10.78.128.1 with HTTP; Fri, 6 Oct 2006 10:18:37 -0700 (PDT)
Message-ID: <67d53e40610061018k71d83bcw5f45f770e36aac87@mail.gmail.com>
Date: Fri, 6 Oct 2006 20:18:38 +0300
From: "Markus Laire" <malaire@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Subject: Scripting - write to HD support?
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
X-List-Received-Date: Fri, 06 Oct 2006 17:18:42 -0000

On 10/5/06, Marco Gerards <mgerards@xs4all.nl> wrote:
> I'm looking forwards to your ideas, questions, suggestions, criticism
> and bug reports. :-)

Will there be any support for writing data to HD? Even a simple
support for writing some data to HD would allow quite a lot of ideas
to be implemented in grub which would be impossible with read-only
access.

Full support for writing to filesystems is likely far too much to ask.

But what about a possibility to create a certain file in advance (e.g.
/boot/grub/mydata filled with e.g. 1MB of zeroes) and then an ability
to write to that file without changing the size of the file.

Alternative idea would be to create a partition (without any
filesystem) specifically for saving some data from grub, and then grub
would just give a read/write access to that partition as a single
block of data.

-- 
Markus Laire


