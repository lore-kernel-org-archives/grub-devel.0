Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CHNTH-0000oP-Re
	for mharc-grub-devel@gnu.org; Tue, 12 Oct 2004 10:17:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CHNTE-0000nY-MY
	for grub-devel@gnu.org; Tue, 12 Oct 2004 10:17:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CHNTD-0000mw-CX
	for grub-devel@gnu.org; Tue, 12 Oct 2004 10:17:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CHNTD-0000mt-9X
	for grub-devel@gnu.org; Tue, 12 Oct 2004 10:17:43 -0400
Received: from [207.217.120.227] (helo=starling.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CHNLw-0000RT-Qp
	for grub-devel@gnu.org; Tue, 12 Oct 2004 10:10:13 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[10.0.0.2])
	by starling.mail.pas.earthlink.net with asmtp (Exim 4.34)
	id 1CHNLw-0001yJ-3e
	for grub-devel@gnu.org; Tue, 12 Oct 2004 07:10:12 -0700
Mime-Version: 1.0 (Apple Message framework v619)
Content-Transfer-Encoding: 7bit
Message-Id: <6C8637B2-1C58-11D9-AD2F-000A95A0560C@penguinppc.org>
Content-Type: text/plain; charset=US-ASCII; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 12 Oct 2004 09:10:08 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec792e90dd89ef3223ca3144b445e647ee00350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.92
Subject: ChangeLogs?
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
X-List-Received-Date: Tue, 12 Oct 2004 14:17:45 -0000

ChangeLog files are new to me, so could somebody help explain them? 
(Yes I've read the GNU Coding Standards.)

It seems to me that the ChangeLog is an anachronism born in a time 
before source control systems, and a poor substitute for the actual 
patch. The GCS does not explain the role of the ChangeLog file in the 
context of a system like CVS, and I find that to be a glaring omission. 
Why would you want a ChangeLog when CVS can tell you what *really* 
happened?

I guess my real problem is the level of detail in the ChangeLog: way 
too much, or way too little. If you want that much detail, read the 
patch. "New variable" doesn't give you enough detail anyways: What type 
is it? Where is it initialized? Where is it used? Or it gives you too 
much detail: maybe you just want to know that there's a firmware bug in 
certain systems that we work around by setting a flag so later code 
knows to avoid it.

There are also many ChangeLog features (such as say "macro" instead of 
"#define", and "variable" instead of "global") which are not described 
in the GCS, so I assume these are either project/maintainer-specific, 
or unwritten rules that all GNU members "just know". That makes it very 
difficult to follow them.

-Hollis



