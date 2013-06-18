Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Up18q-0002I5-CV
	for mharc-grub-devel@gnu.org; Tue, 18 Jun 2013 15:00:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59268)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1Up18n-0002Ec-0n
	for grub-devel@gnu.org; Tue, 18 Jun 2013 15:00:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1Up18l-0007Us-4N
	for grub-devel@gnu.org; Tue, 18 Jun 2013 15:00:28 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:35038)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1Up18k-0007Ud-Vg
	for grub-devel@gnu.org; Tue, 18 Jun 2013 15:00:27 -0400
X-Authority-Analysis: v=2.0 cv=f9nK9ZOM c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=Qsx_du5GiBkA:10 a=bfzWQn4VrGAA:10 a=pLDucpp4W1YA:10
	a=S1A5HrydsesA:10 a=IkcTkHD0fZMA:10 a=fxJcL_dCAAAA:8
	a=KGjhK52YXX0A:10 a=S9qRBENXw4oA:10 a=pGLkceISAAAA:8
	a=QfKxxUxMAAAA:8 a=DQQN12X7bswv_a_xocYA:9 a=QEXdDO2ut3YA:10
	a=MSl-tDqOz04A:10 a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Authenticated-User: 
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:52831] helo=[10.1.1.236])
	by cdptpa-oedge03.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id 3E/0D-05415-A4EA0C15; Tue, 18 Jun 2013 19:00:26 +0000
Message-ID: <51C0AE4A.30509@ubuntu.com>
Date: Tue, 18 Jun 2013 15:00:26 -0400
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:17.0) Gecko/20130509 Thunderbird/17.0.6
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Dedicated LVM volume as alternative to embedding
References: <CAFzhf4pWu1Pbz7hYT7vXcCKZemjC8p-rMFgkiBRygm8VSQ0G1A@mail.gmail.com>
	<51ABF0BF.6050508@gmail.com>
	<20130603084241.495befc5@opensuse.site>
	<51AC6B66.4030700@gmail.com>
In-Reply-To: <51AC6B66.4030700@gmail.com>
X-Enigmail-Version: 1.5.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.120
Cc: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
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
X-List-Received-Date: Tue, 18 Jun 2013 19:00:30 -0000

-----BEGIN PGP SIGNED MESSAGE-----
Hash: SHA1

On 6/3/2013 6:09 AM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 03.06.2013 06:42, Andrey Borzenkov wrote:
>> В Mon, 03 Jun 2013 03:26:23 +0200 Vladimir 'φ-coder/phcoder'
>> Serbinenko <phcoder@gmail.com> пишет:
>> 
>>> This solution wouldn't play well with LVM layers. A better
>>> solution is being jointly developped with lvm guys.
>> 
>> Do you have pointers to this discussion?
>> 
>> 
> meatspace://berlin/linuxtag

What kind of URL is that?



-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.17 (MingW32)
Comment: Using GnuPG with Thunderbird - http://www.enigmail.net/

iQEcBAEBAgAGBQJRwK5KAAoJEJrBOlT6nu75dQwH/jqqMkiK0wtdDE3dCkqt9z5/
fOmuARt4u0XeQ4T7IXUJ19DDbi6ZNSs/7XiVQZFixhkfhmUrlhjRiVlsffATtIU0
lHT+rJYlLRexaIisfVATaH925l+chA6k1lXkAmXbiev2OfGQdPh8DOL4Ztoa9jOJ
zZd90eWJVB6ZSFZizVQ3ETKjTzxFp6VRCO0NmyyugnFL8BQ9/hTyX6XkoMAgDZN2
UV84d3Tn+2KVxT2yAtYin8cD0Ac7JSzv2O01KhVLaV1inNqoeFxeqtj1P4oQ5GHf
XzDxYMUOa4YxzAC9PUeeH5Mrg2j7haFahR47hnynURj3nnEQKGQuZUku17PPxUE=
=7oIa
-----END PGP SIGNATURE-----

