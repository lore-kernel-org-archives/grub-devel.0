Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GuLVr-0002Us-58
	for mharc-grub-devel@gnu.org; Tue, 12 Dec 2006 23:14:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GuLVp-0002UF-28
	for grub-devel@gnu.org; Tue, 12 Dec 2006 23:14:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GuLVn-0002Tt-A5
	for grub-devel@gnu.org; Tue, 12 Dec 2006 23:14:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GuLVn-0002Tq-6g
	for grub-devel@gnu.org; Tue, 12 Dec 2006 23:14:31 -0500
Received: from [207.69.195.71] (helo=pop-siberian.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GuLVn-00028N-1Q
	for grub-devel@gnu.org; Tue, 12 Dec 2006 23:14:31 -0500
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-siberian.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1GuLVm-0000WV-00
	for grub-devel@gnu.org; Tue, 12 Dec 2006 23:14:30 -0500
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200612122354.41559.okuji@enbug.org>
References: <1161892715.17811.33.camel@basalt.austin.ibm.com>
	<20061209053133.GA2526@saphi> <1165956970.28426.21.camel@basalt>
	<200612122354.41559.okuji@enbug.org>
Content-Type: text/plain
Date: Tue, 12 Dec 2006 22:14:29 -0600
Message-Id: <1165983269.10549.11.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: identifying module types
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
X-List-Received-Date: Wed, 13 Dec 2006 04:14:33 -0000

On Tue, 2006-12-12 at 23:54 +0100, Yoshinori K. Okuji wrote:
> I am for making "type"s arbitrary. If one wants to use a "type" as an UUID, 
> she can. If one wants to use a "type" as a symbolic name, she can. I think it 
> is the most flexible and simplest way to make the interpretation of "type"s 
> up to the user. 

Makes sense to me. We should make sure we have at least 32 bytes of type
to represent 16-byte UUIDs in ASCII, and ideally 36 to accommodate the
four hyphens.

-Hollis



