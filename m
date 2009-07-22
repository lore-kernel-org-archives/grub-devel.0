Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfuN-0006fp-E5
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:47:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfuK-0006ev-W8
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:47:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfuG-0006dV-GP
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:47:12 -0400
Received: from [199.232.76.173] (port=48580 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfuG-0006dQ-3U
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:47:08 -0400
Received: from aybabtu.com ([69.60.117.155]:39638)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MTfuF-0004nP-DT
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:47:07 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTeoP-0007Ag-Ov
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:37:02 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTfu9-0002NM-MP
	for grub-devel@gnu.org; Wed, 22 Jul 2009 19:47:01 +0200
Date: Wed, 22 Jul 2009 19:47:01 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090722174701.GL8706@thorin>
References: <d7ead6de0907210603k86cf85er4daefb95915e9f22@mail.gmail.com>
	<1248196443.27068.86.camel@mj>
	<d7ead6de0907211301m203528aag9316b1538a0229ab@mail.gmail.com>
	<4A660CE9.6040104@gmail.com> <1248211910.18091.8.camel@mj>
	<d7ead6de0907211445r207a4057p9b282741e4d8737@mail.gmail.com>
	<1248213902.18091.20.camel@mj> <4A66218A.3020506@gmail.com>
	<1248215855.18091.32.camel@mj> <4A663472.5090205@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4A663472.5090205@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] UUID support for UFS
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
X-List-Received-Date: Wed, 22 Jul 2009 17:47:13 -0000

On Tue, Jul 21, 2009 at 11:34:42PM +0200, Javier Martín wrote:
>> If int and int32_t are different types, gcc will warn about it, at least
>> for implicit conversion with data loss.
> Oh, yes... with the current build system and without -Werror, warnings  
> are _very_ visible. </sarcasm>

Javier, I think I told you once already, but if you're interested in
productive discussion you should drop that tone.

As for -Werror, we're already discussing about enabling it in another
thread.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


