Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ll5MV-00045L-GB
	for mharc-grub-devel@gnu.org; Sat, 21 Mar 2009 13:51:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ll5MT-00042m-Cu
	for grub-devel@gnu.org; Sat, 21 Mar 2009 13:51:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ll5MN-0003xR-FS
	for grub-devel@gnu.org; Sat, 21 Mar 2009 13:51:56 -0400
Received: from [199.232.76.173] (port=53386 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ll5MM-0003xF-QT
	for grub-devel@gnu.org; Sat, 21 Mar 2009 13:51:50 -0400
Received: from mx20.gnu.org ([199.232.41.8]:18198)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ll5MM-0001vU-C6
	for grub-devel@gnu.org; Sat, 21 Mar 2009 13:51:50 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1Ll5ML-00056k-Cp
	for grub-devel@gnu.org; Sat, 21 Mar 2009 13:51:49 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Ll5D7-0005qq-I7
	for grub-devel@gnu.org; Sat, 21 Mar 2009 18:42:18 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Ll5MJ-0004ln-7E
	for grub-devel@gnu.org; Sat, 21 Mar 2009 18:51:47 +0100
Date: Sat, 21 Mar 2009 18:51:47 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090321175147.GD18284@thorin>
References: <ca0f59980903141227x2c6172g47a2f712af563cbc@mail.gmail.com>
	<20090315154002.GC24554@thorin>
	<ca0f59980903162254me9f2ac7v8bef8f6070cea1c@mail.gmail.com>
	<20090318101542.GC20072@thorin>
	<ca0f59980903180643h66ba2d2dk9e9a2932aad76d24@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980903180643h66ba2d2dk9e9a2932aad76d24@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] patch to compile grub2 in msys/mingw environment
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
X-List-Received-Date: Sat, 21 Mar 2009 17:51:57 -0000

On Wed, Mar 18, 2009 at 09:43:33PM +0800, Bean wrote:
> 
> The header file <windows.h> is included after grub_millisleep, so
> Sleep is not defined yet, perhaps it'd be better to move #include
> <windows.h> to the beginning of file.

Agreed.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


