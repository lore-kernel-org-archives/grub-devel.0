Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mzo8F-0005Hp-H5
	for mharc-grub-devel@gnu.org; Mon, 19 Oct 2009 05:02:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mzo8D-0005GL-UV
	for grub-devel@gnu.org; Mon, 19 Oct 2009 05:02:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mzo88-0005EG-V8
	for grub-devel@gnu.org; Mon, 19 Oct 2009 05:02:21 -0400
Received: from [199.232.76.173] (port=49934 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mzo88-0005EA-O0
	for grub-devel@gnu.org; Mon, 19 Oct 2009 05:02:16 -0400
Received: from mail-pz0-f190.google.com ([209.85.222.190]:62928)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Mzo88-000712-19
	for grub-devel@gnu.org; Mon, 19 Oct 2009 05:02:16 -0400
Received: by pzk28 with SMTP id 28so3156121pzk.27
	for <grub-devel@gnu.org>; Mon, 19 Oct 2009 02:02:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=2OD2jrNBlt5ODDe2j3IjKWz+U7mr6IhlczIKRewOhJ8=;
	b=TD1FJ8AzWW1E/q+DCdooRCy2Q8vdz4+UEHSgmYJK3h7ZYWW4UJ1dTWkUWNCSoc5bmn
	g45jddwgQo1oCiK5Lo8q6INWUoFCt6JmKMRqGSZZ9oXKoUB1ifl2XZb51jreNdbumj/k
	x6A9CFq/xC/XPa6dqsGJVyKf5odCsKg7laq+o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=CSZKYUifaVW45mtAt8hpJoJx/0QCFx9zpLBJWHDdAXYP2K8WJsQ7temAOb+kFHrxN1
	laZNZVVX5PLFKetitEaUZ3wtGPuR7tlDwqgoXMZZDg7O7Qu4ol6q4QDtHoXFsI1pBq6R
	Yw+CPB1AokvXSqbBDav/FDqfBT1eX/Aqgmaq0=
MIME-Version: 1.0
Received: by 10.141.22.2 with SMTP id z2mr1550204rvi.122.1255942933911; Mon, 
	19 Oct 2009 02:02:13 -0700 (PDT)
In-Reply-To: <20091016211338.GA9051@thorin>
References: <ca0f59980910160745t5a7bd7f2n2120a257cbe13402@mail.gmail.com>
	<4AD8909E.4080207@gmail.com>
	<ca0f59980910160913o32707807ia1b62d3e195adab@mail.gmail.com>
	<4AD8A3B3.6030101@gmail.com>
	<ca0f59980910161020h17c980e4i3e46f8007268adbf@mail.gmail.com>
	<4AD8AD9B.4000304@gmail.com> <20091016211338.GA9051@thorin>
Date: Mon, 19 Oct 2009 17:02:13 +0800
Message-ID: <ca0f59980910190202q5f4f114q5502df213af074d@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [GITGRUB] Support PXE option and new command pxecfg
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
X-List-Received-Date: Mon, 19 Oct 2009 09:02:22 -0000

Hi,

Update:

Now pxe fs exports PXE_MAC and PXE_IP on startup.
pxecfg can support multiple files, and the syntax is changed a bit:

 ip {
   192 {
     168.2 {
       command = "echo ip 192.168.2.*"
     }

     169 {
       command = "echo ip 192.169.*.*"
     }

     command = "echo ip 192.*.*.*"
   }
 }

 mac {
   00-0c-29-1a {
     command = "echo mac 00-0c-29-1a-*-*"
   }

   command = "echo mac *-*-*-*-*-*"
 }

The top level pxe node is removed, and you can have multiple ip or mac section.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


