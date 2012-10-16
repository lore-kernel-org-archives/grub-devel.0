Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TODwx-0003KA-UA
	for mharc-grub-devel@gnu.org; Tue, 16 Oct 2012 16:41:15 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34191)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TODwv-0003JN-8t
	for grub-devel@gnu.org; Tue, 16 Oct 2012 16:41:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TODwt-0004YP-Un
	for grub-devel@gnu.org; Tue, 16 Oct 2012 16:41:13 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:15258)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1TODwt-0004YG-QN
	for grub-devel@gnu.org; Tue, 16 Oct 2012 16:41:11 -0400
X-Authority-Analysis: v=2.0 cv=Dp3UCRD+ c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=Qsx_du5GiBkA:10 a=T3ddMRUbpJkA:10 a=S1A5HrydsesA:10
	a=8nJEP1OIZ-IA:10 a=fxJcL_dCAAAA:8 a=imOHEDrGkTYA:10
	a=danhDmx_AAAA:8 a=QfKxxUxMAAAA:8 a=x5kPpPTKWQ8g0TCptEEA:9
	a=wPNLvfGTeEIA:10 a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:12648] helo=[10.1.1.235])
	by cdptpa-oedge04.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id EE/39-11677-666CD705; Tue, 16 Oct 2012 20:41:10 +0000
Message-ID: <507DC666.4080508@ubuntu.com>
Date: Tue, 16 Oct 2012 16:41:10 -0400
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:16.0) Gecko/20121010 Thunderbird/16.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Ghost LDM partitions
References: <50749091.7050300@ubuntu.com>
In-Reply-To: <50749091.7050300@ubuntu.com>
X-Enigmail-Version: 1.4.5
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.120
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 16 Oct 2012 20:41:14 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On 10/9/2012 5:01 PM, Phillip Susi wrote:
> Re: https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1061255
> 
> It sounds like the user has some left over LDM headers on the disk
> but is no longer using LDM.  Parted does not recognize the disk as
> LDM, but grub does.  I am guessing that this is because grub is
> failing to skip the LDM check if the dos partition table does not
> show it is an LDM partition?

Got another bug report with attached dump of the start and end of the
disk that does indeed show left over LDM headers.  I think the ldm
probe code needs to check for a valid dos partition table containing
an LDM partition.


-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (MingW32)
Comment: Using GnuPG with Mozilla - http://www.enigmail.net/

iQEcBAEBAgAGBQJQfcZmAAoJEJrBOlT6nu75CD4H/jLfGMWQHSuZPRR5P+hJrH3E
gVoPAf1vlpdaMbeYCWwf2k+xAmopKfMlLcvfc47V/ahQXUcpJV7sNOwAG+4uq7X5
qxV5nbj9cHxafhtXOPQqUxQSP1C2Kj33f8gq6A2YcW9NQ0AX9ValBaJXjn4jiCLk
5eiAeddsfK2qqjR8B5ARyeqJrH93FinBn+JYKSJyq/YRDJbYTo8ScG/NIhZ9eGSR
eS23R7irXzZqS/VfLbi2wAwjRVwPN1HXEq+ye7tZjuJ8PWBq2QS5BIaRQTXwsdrG
raDWevfsNCf6zyUl2hKxmRutHbDxMd3SuoDfKraE237Zgb7Zv6SPFV0Vsz8M/Ok=
=JF0d
-----END PGP SIGNATURE-----

