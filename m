Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NX83N-00012V-Ry
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 01:59:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NX83L-000127-FN
	for grub-devel@gnu.org; Tue, 19 Jan 2010 01:59:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NX83F-00010w-SE
	for grub-devel@gnu.org; Tue, 19 Jan 2010 01:59:01 -0500
Received: from [199.232.76.173] (port=51521 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NX83F-00010t-Id
	for grub-devel@gnu.org; Tue, 19 Jan 2010 01:58:57 -0500
Received: from moutng.kundenserver.de ([212.227.17.9]:54179)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1NX83E-00064K-Vf
	for grub-devel@gnu.org; Tue, 19 Jan 2010 01:58:57 -0500
Received: from [85.180.18.57] (e180018057.adsl.alicedsl.de [85.180.18.57])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MIyEr-1NZ2vO1xk1-0038bB; Tue, 19 Jan 2010 07:58:55 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <a5d587fb1001181803w1069cf61p5010e3782dc10a2d@mail.gmail.com>
References: <a5d587fb1001181803w1069cf61p5010e3782dc10a2d@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 19 Jan 2010 07:58:54 +0100
Message-ID: <1263884334.3380.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.2 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19mUqhkvPLzLQDYw7jWMNtTX34mvvkjvftUNFq
	FEQH79+CkNtytKzOzMVdGKMJVlR49xSZyZquoDUMAcZTohYQX2
	zwQRdv94qu3zDeBPDRglaBSib5qfZCd
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-mkrescue no longer supports adding extra files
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
X-List-Received-Date: Tue, 19 Jan 2010 06:59:04 -0000

Am Dienstag, den 19.01.2010, 03:03 +0100 schrieb Michal Suchanek:
> Hello
> 
> in the past grub-mkrescue allowed for adding files into the rescue medium.
> 
> This is no longer supported which I find quite annoying. The rescue
> image does not support any font and I cannot put any menu on it.
> 
> It would be nice if the overlay functionality could be restored.
> 
> Thanks
> 
> Michal

It still does. It's just not anymore --overlay but SOURCE, i.e.
grub-mkrescue --output=grub.iso overlay1 overlay2 ...

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



