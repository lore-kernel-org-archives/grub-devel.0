Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J0bcu-00010O-HI
	for mharc-grub-devel@gnu.org; Fri, 07 Dec 2007 06:44:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J0bcs-00010C-Vl
	for grub-devel@gnu.org; Fri, 07 Dec 2007 06:44:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J0bcp-0000y1-TY
	for grub-devel@gnu.org; Fri, 07 Dec 2007 06:44:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J0bcp-0000xh-OI
	for grub-devel@gnu.org; Fri, 07 Dec 2007 06:44:11 -0500
Received: from spiffy.freedom.ind.br ([201.35.65.91] helo=freedom.ind.br)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <otavio@freedom.ind.br>) id 1J0bcp-000627-8m
	for grub-devel@gnu.org; Fri, 07 Dec 2007 06:44:11 -0500
Received: from freedom.ind.br (localhost [127.0.0.1])
	by freedom.ind.br (Postfix) with ESMTP id 8D43E19C311
	for <grub-devel@gnu.org>; Fri,  7 Dec 2007 09:43:56 -0200 (BRST)
Received: from lab.ossystems.com.br (localhost [127.0.0.1])
	by freedom.ind.br (Postfix) with SMTP id 0BDF118AFEA
	for <grub-devel@gnu.org>; Fri,  7 Dec 2007 09:43:52 -0200 (BRST)
Received: from 201.40.162.47 ([201.40.162.47] helo=lab.ossystems.com.br) by
	mail.freedom.ind.br; 7 Dec 2007 09:43:52 -0200
Received: (nullmailer pid 13484 invoked by uid 1000);
	Fri, 07 Dec 2007 11:43:53 -0000
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1196963148.15804.44.camel@dv>
	<87mysnwvgn.fsf@lab.ossystems.com.br> <4758A4EA.4070109@casema.nl>
From: Otavio Salvador <otavio@debian.org>
Organization: O.S. Systems Ltda.
X-URL: http://www.debian.org/~otavio/
X-Attribution: O.S.
Date: Fri, 07 Dec 2007 09:43:53 -0200
In-Reply-To: <4758A4EA.4070109@casema.nl> (willem's message of "Fri\,
	07 Dec 2007 02\:42\:02 +0100")
Message-ID: <87ir3awwzq.fsf@lab.ossystems.com.br>
User-Agent: Gnus/5.11 (Gnus v5.11) Emacs/22.0.95 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: Switching to git?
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
X-List-Received-Date: Fri, 07 Dec 2007 11:44:15 -0000

willem <wli222@casema.nl> writes:

> Otavio Salvador wrote:
>> Pavel Roskin <proski@gnu.org> writes:
>>
>>   
>>> Other GNU projects have switched to git.  Savannah supports git.  The
>>> list of the GNU projects using git is pretty impressive:
>>> http://git.sv.gnu.org/gitweb/
>>>
>>> I think GNU GRUB would be a welcome addition.
>>>     
>>
>> +1. I brought this up to discussion some time ago here but hadn't much
>> feedback. I hope we can move forward this time :-D
>>
>>   
> I did look at git.
> I agree , git is better than svn.

It's much better and makes the integration work much easier to the
team too.

People can start to provide GIT trees, instead of patches, for review
and once it has been accepted, and paper work done, a single git merge
does the magic :-)

-- 
        O T A V I O    S A L V A D O R
---------------------------------------------
 E-mail: otavio@debian.org      UIN: 5906116
 GNU/Linux User: 239058     GPG ID: 49A5F855
 Home Page: http://otavio.ossystems.com.br
---------------------------------------------
"Microsoft sells you Windows ... Linux gives
 you the whole house."


